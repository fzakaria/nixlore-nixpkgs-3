From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim_configurable to vim 8.0005
Date: Wed, 21 Sep 2016 20:31:57 +0000
Message-ID: <18801.c248733880@nixpkgs.nixlore.dev>
In-Reply-To: <18801@nixpkgs.nixlore.dev>
References: <18801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18801#issuecomment-248733880
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winksaville the `attr.path or true` is common. It is there because `config` might not have a `vim` attribute, or if it has, that `vim` attribute set might not have a `darwin` attribute. Accessing an invalid key will yield an error, but the `or true` will "catch" the error and return true instead:
```
nix-repl> config = { vim = { linux = true; }; }

nix-repl> config.vim.darwin
error: attribute ‘darwin’ missing, at (string):1:1

nix-repl> config.vim.darwin or true
true
```
@LnL7 was suggesting you remove the `optional` so when you build `vim` the patch gets applied.

Another option would be to get the source manually and apply the patch. Or with help of nix:
```
 ~/nixpkgs nix-shell . -A vim_configurable 

[nix-shell:~/nixpkgs]$ cd /tmp

[nix-shell:/tmp]$ unpackPhase
[3punpacking source archive /nix/store/yhz9549411wsyfp5anxlclgcb266xvva-vim-v7.4.826-src
[qsource root is vim-v7.4.826-src

[nix-shell:/tmp]$ cd vim-v7.4.826-src/

[nix-shell:/tmp/vim-v7.4.826-src]$ $prePatch 

[nix-shell:/tmp/vim-v7.4.826-src/src]$ patch < ~/nixpkgs/pkgs/applications/editors/vim/python_framework.patch
patching file configure
[...]
```
This will most probably fail and you can inspect further. Interestingly the patch did not apply for me with the old vim version either...
