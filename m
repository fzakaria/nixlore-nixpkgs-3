From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: provide a default vimrc
Date: Fri, 26 Feb 2016 22:17:35 +0000
Message-ID: <13486.c189505884@nixpkgs.nixlore.dev>
In-Reply-To: <13486@nixpkgs.nixlore.dev>
References: <13486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13486#issuecomment-189505884
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its like zsh: People from zsh say "keep zsh plain - otherwise it will behave the way it should not". People expecting Vim expect Vim. However admins tend to want to use "their vim" - and nixpkgs allows that: 

```
  vimMarc =
     vim_configurable.customize {
       name = "vim-marc-weber";
       vimrcConfig.vam.knownPlugins = vimPluginsUsedByMarcWeber;
       vimrcConfig.vam.pluginDictionaries = [
        ''vim-addon-manager''
        { "name" = ''github:MarcWeber''; }
        { "name" = ''vim-addon-other''; }
        { "name" = ''vim-addon-local-vimrc''; }
        { "name" = ''snipmate''; }
        { "name" = ''vim-snippets''; }
        { "name" = ''vim-addon-mru''; }
        { "name" = ''vim-addon-commenting''; }
        { "name" = ''vim-addon-sql''; }
        { "name" = ''vim-addon-completion''; }
        { "name" = ''vim-addon-async''; }
        { "name" = ''tlib''; }
        { "name" = ''vim-addon-toggle-buffer''; }
        { "name" = ''vim-addon-git''; }
        { "name" = ''vim-addon-mw-utils''; }
        { "name" = ''vim-addon-goto-thing-at-cursor''; }
        { "name" = ''matchit.zip''; }
        { "name" = ''vim-addon-syntax-checker''; }
        { "name" = ''vim-addon-rfc''; }
        { "name" = ''vim-addon-surround''; }
        { "name" = ''vim-addon-toc''; }
        { "name" = ''vim-addon-haskell''; "filename_regex" = ''\%(\%(l\)hs\|cabal\)$$''; }
        { "filename_regex" = ''\%(php\|inc\|php.inc\|hsc\|lhs\)$$''; "names" = [ ''phpcomplete'' ''vim-addon-xdebug'' ''vim-addon-php-manual'' ]; }
        { "filename_regex" = ''\.\%(iced\|coffee\)$$''; "names" = [ ''sourcemap.vim'' ''vim-iced-coffee-script'' ]; }
        { "name" = ''vim-addon-haskell''; "filetype_regex" = ''\%(cabal\|hs\|hsc\|lhs\)$$''; }
        { "filetype_regex" = ''\%(rb)$$''; "names" = [ ''vim-ruby'' ''vim-addon-rdebug'' ''vim-addon-ruby-debug-ide'' ''textobj-rubyblock'' ]; }
        { "filetype_regex" = ''\%(rs)$$''; "names" = [ ''rust'' ]; }
        { "filetype_regex" = ''\%(nix)$$''; "names" = [ ''vim-addon-nix'' ]; }
        { "filetype_regex" = ''\%(vim)$$''; "names" = [ ''reload'' ''vim-dev-plugin'' ]; }
        { "name" = ''sparkup''; "filename_regex" = ''\%(html\|xml\|php\|php.inc\|inc\)''; }
        ];
     };

```

Then you have "vim-marc-weber" in PATH as well as vim and everybody is happy.

On the other hand I totally agree that having any .vimrc will trigger "nocompatible" setting which is what almost all user expect today - and those who don't miss a lot of nice thinngs such as file completion.  I agree that having defaults could make sense - the question is: should we name it vim then. Same applies to Emacs and whatnot. People even reverse ; : to have less typing. Everybody using Vim everyday does have that much customization that its hard to work again with plain Vim.

Thus eventually an option could be having 'vim-with-nix-defaults' - then .nix syntax checking and such could be provided by default which really is helpful - and people are likely to find it by tab completion. Those expecting vi or vim will get what they expect.
