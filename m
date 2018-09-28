From: "akavel" <akavel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: unable to use plugin syntax files
Date: Fri, 28 Sep 2018 19:05:47 +0000
Message-ID: <39364.c425536054@nixpkgs.nixlore.dev>
In-Reply-To: <39364@nixpkgs.nixlore.dev>
References: <39364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39364#issuecomment-425536054
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same problem. As far as I understand the situation, **this is a bug ~~in *vim-utils.nix*~~** (*edit:* in vim8/neovim's handling of packpath? see further below). Specifically, *vim-utils.nix* in nixpkgs currently contains [the following fragment](https://github.com/NixOS/nixpkgs/blob/206e58bde8fc493df5d8d4da9790f758ec7fc4eb/pkgs/misc/vim-plugins/vim-utils.nix#L301-L303):

```nix
      ''
        set packpath-=~/.vim/after
        set packpath+=${packDir packages}
        set packpath+=~/.vim/after
      ''
```

where `+=` means user plugins are *appended* at the ***end*** of **packpath**.

I checked the code of one of the top "classical" Vim plugin managers — Vundle — and it *prepends* the user plugins at the ***beginning*** of **rtp**, with `^=` operator, [as seen below](https://github.com/VundleVim/Vundle.vim/blob/9a38216a1c0c597f978d73547d37681fc689c90d/autoload/vundle/config.vim#L194-L204):

```viml
  let paths = map(copy(g:vundle#bundles), 'v:val.rtpath')
  let prepends = join(paths, ',')
  let appends = join(paths, '/after,').'/after'
  exec 'set rtp^='.fnameescape(prepends)
  exec 'set rtp+='.fnameescape(appends)
```

(Only the explicitly named `/after` subdirectories of the plugins are *appended* to the list with `+=`; the default action is to *prepend* with `^=`.)

The behavior of Vundle also matches the semantics of the default value of rtp (a.k.a. runtimepath) on Unix as specified [in Vim manual](http://vimhelp.appspot.com/options.txt.html#%27runtimepath%27):

```
default:
	Unix: "$HOME/.vim,
		$VIM/vimfiles,
		$VIMRUNTIME,
		$VIM/vimfiles/after,
		$HOME/.vim/after"
```

I was hit by this problem when trying to load the `vim-go` plugin into `neovim`. Unforutnately, its filetype plugin fails to load (disabling many important features of vim-go), because the `ftplugin/go.vim` file from $VIMRUNTIME is earlier in runtime path than vim-go's one, as a result of the above bug in *vim_customizable* a.k.a. *vim-utils.nix*. 

***EDIT:*** After some more digging, I believe this is actually just how neovim (and vim8?) behaves. I don't understand why it's so. I forked nixpkgs and changed the snippet to:

```nix
      ''
        set packpath^=${packDir packages}
      ''
```

but the plugin directories are still appended at the end of `rtp`, which makes them problematic to use for syntax and/or ftplugin functionality.

My current workaround is to add the following string at the beginning of my .vimrc:

```nix
    let
      loadPlugin = plugin: ''
          set rtp^=${plugin.rtp}
          set rtp+=${plugin.rtp}/after
        '';
    in ''
      " Workaround for broken handling of packpath by vim8/neovim for ftplugins
      filetype off | syn off
      ${builtins.concatStringsSep "\n"
        (map loadPlugin plugins)}
      filetype indent plugin on | syn on
    ''
```
