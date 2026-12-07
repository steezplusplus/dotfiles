# Path to oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"

# Zsh theme
ZSH_THEME="robbyrussell"

# Zsh plugins
plugins=(git node npm fast-syntax-highlighting)

# Run oh my zsh
source $ZSH/oh-my-zsh.sh

# Enable vi mode
bindkey -v

# Reduce delay when switching between vim insert and normal mode (in ms)
export KEYTIMEOUT=1

# Navigate tab completion menu with hjkl 
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -v '^?' backward-delete-char

# Change cursor shape depending on current vi mode - block for normal, beam for insert
function zle-keymap-select {
  if [[ ${KEYMAP} == vicmd ]] ||
     [[ $1 = 'block' ]]; then
    echo -ne '\e[1 q'
  elif [[ ${KEYMAP} == main ]] ||
       [[ ${KEYMAP} == viins ]] ||
       [[ ${KEYMAP} = '' ]] ||
       [[ $1 = 'beam' ]]; then
    echo -ne '\e[5 q'
  fi
}
zle -N zle-keymap-select

# Starts each new prompt in insert mode with beam cursor
function zle-line-init() {
    zle -K viins
    echo -ne "\e[5 q"
}
zle -N zle-line-init

echo -ne '\e[5 q' # Use beam cursor on startup
preexec() { echo -ne '\e[5 q' ;} # Reset to beam cursor before each command

# Add snap binaries to path (neovim was installed via snap)
export PATH="$PATH:/snap/bin"

# Aliases
alias garden="code ~/dev/digital-garden/"

# Node Version Manager configs
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

export PATH="$HOME/.local/bin:$PATH"