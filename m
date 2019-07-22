From: "tqbl" <tqbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: unable to use plugin syntax files
Date: Mon, 22 Jul 2019 13:52:23 +0000
Message-ID: <39364.c513800296@nixpkgs.nixlore.dev>
In-Reply-To: <39364@nixpkgs.nixlore.dev>
References: <39364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39364#issuecomment-513800296
X-GitHub-Login: tqbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that the default runtimepath [includes `$VIMRUNTIME` already](https://github.com/vim/vim/blob/ccd6e3471df5250611a78489384a91c65fcc43c4/src/os_unix.h#L380). Vim does appear to respect the order in packpath, but this doesn't matter because the paths will be appended to a runtimepath that is already non-empty. This is not a bug in vim (or neovim) as far as I'm concerned.

The good news is that directories _can_ be included in the default runtimepath before `$VIMRUNTIME`: either via `$VIM/vimfiles` or `RUNTIME_GLOBAL` (and via ~/.vim, of course). `RUNTIME_GLOBAL` is not set by default, but can be during compile-time using the `--with-global-runtime` option. In any case, the `set packpath` code would no longer be needed in the vimrc.

I don't know if there's a clean way to do this if the interface is to be preserved. I managed to get things working with the `--with-global-runtime` option, but the code is ugly. I basically modified the configure function to first call `vim.overrideAttrs` before calling itself again with the result. I don't know how you would implement the 'vimfiles' approach; you would want to create a symlink in the original vim_configurable output path, but how?

Ultimately, I think breaking changes need to be made if we want clean code.

P.S. I believe this is also the cause of LnL7/vim-nix#11, to mentioned another issue.
