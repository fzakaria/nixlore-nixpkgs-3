From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: terminal command not working
Date: Mon, 24 Jul 2017 02:33:32 +0000
Message-ID: <27603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27603
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The terminal feature of Neovim is broken.

### Steps to reproduce

Open neovim. Run `:terminal`.
```
E903: Process for command "/run/current-system/sw/bin/zsh" could not be spawned.
```

## Technical details

```
$ nvim --version
NVIM 0.1.7
Build type: Release
Compilation: /nix/store/j1yn1np5g2vgm5yp8qmqg67x8riwy2kr-gcc-wrapper-5.4.0/bin/gcc -Wconversion -O2 -DNDEBUG -DDISABLE_LOG -Wall -Wextra -pedantic -Wno-unused-parameter -Wstrict-prototypes -std=gnu99 -Wvla -fstack-protector-strong -fdiagnostics-color=auto -DINCLUDE_GENERATED_DECLARATIONS -DHAVE_CONFIG_H -D_GNU_SOURCE -I/build/neovim-v0.1.7-src/build/config -I/build/neovim-v0.1.7-src/src -I/nix/store/prdp3mdlxbvh02bfbmrdri3jbih9ij33-libuv-1.11.0/include -I/nix/store/qac35ps3qi2f8akv8id7dlixj974yrd3-libmsgpack-2.0.0/include -I/nix/store/3srljj2vdfs745r15cfzfdcrfq5zsmch-unibilium-1.2.0/include -I/nix/store/z0fzk5bibksvdwy7bdzy3chgiwlbnsbk-libtermkey-0.19/include -I/nix/store/v6yw3qs4dx7qx0p1bc3awnaf1fxpz4rb-neovim-libvterm-2016-10-07/include -I/nix/store/qwhcz7k4is9b66vahjihzxhbh92l5i8f-jemalloc-4.3.1/include -I/nix/store/97mn9nbanzl8dm4gqza2d0jnzgi4zxj4-glibc-2.25-dev/include -I/build/neovim-v0.1.7-src/build/src/nvim/auto -I/build/neovim-v0.1.7-src/build/include
Compiled by nixbld

Optional features included (+) or not (-): +acl   +iconv    +jemalloc +tui      
For differences from Vim, see :help vim-differences

   system vimrc file: "$VIM/sysinit.vim"
  fall-back for $VIM: "
/nix/store/dgw1anawj5hma1sab1bp5v7h7rvan4kd-neovim-0.1.7/share/nvim"
```

* System: 17.03.1463.81fceb2554 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.03.1584.48ecdcf598
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27603
