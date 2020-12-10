From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Thu, 10 Dec 2020 06:39:33 +0000
Message-ID: <26754.c742277029@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-742277029
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronchall
Instead of vimrc text, build custom vim like this (see vim_configurable.customize below, the other stuff is my custom vim stuff)
```
{ config, pkgs, ... }:

{
  environment.shellAliases = {
    "view" = "vim -R";
  };
  programs.vim.defaultEditor = true;
  environment.systemPackages = with pkgs; [
    (vim_configurable.customize {
      name = "vim";
      vimrcConfig.customRC = ''
        let mapleader=" "
        map <C-n> :NERDTreeToggle<CR>
	set nocompatible
	set backspace=indent,eol,start
	set history=200
	set ruler
	set showcmd
	set wildmenu
	set ttimeout
	set ttimeoutlen=100
	set display=truncate
	set scrolloff=5
	set incsearch
	set nrformats-=octal
	map Q gq
	inoremap <C-U> <C-G>u<C-U>

        colorscheme delek
        set expandtab
        set tabstop=2
        set shiftwidth=2
        set autoindent
        set showmode
        set hlsearch
        set ignorecase
        set ic
        set smartcase
        set wrap
        "set number
        nnoremap <esc> :noh<return>:w<return><esc>

        if &t_Co > 2 || has("gui_running")
          syntax on
          let c_comment_strings=1
        endif

        filetype plugin indent off
        filetype plugin on

        if has("autocmd")
          augroup vimStartup
            au!
            autocmd BufReadPost *
              \ if line("'\"") >= 1 && line("'\"") <= line("$") |
              \   exe "normal! g`\"" |
              \ endif
          augroup END
        endif " has("autocmd")

        if !exists(":DiffOrig")
          command DiffOrig vert new | set bt=nofile | r ++edit # | 0d_ | diffthis | wincmd p | diffthis
        endif
      '';
      vimrcConfig.packages.nixbundle = with pkgs.vimPlugins; {
        start = [
          The_NERD_Commenter
          The_NERD_tree
          haskell-vim
        ];
      };
    })
  ];
}
```
> > Yes.
> > ```
> >   environment.etc."vimrc".text = ''
> >     syntax on
> >     set hidden
> >   '';
> > ```
>
> environment.etc."vimrc".text doesn't seem to work because vim uses e.g. (from `man vim`):
>
> ```
>        /nix/store/qx3f6nrqgsb0y0sswy4zdw0sv86dwk9x-vim-8.2.0013/share/vim/vimrc
>                       System wide Vim initializations.
> ```
