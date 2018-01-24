From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim doesn't set $MYVIMRC
Date: Wed, 24 Jan 2018 07:10:25 +0000
Message-ID: <34215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34215
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As many others, I use $MYVIMRC in my vimrc not to hardcode the paths. It's supposed to be set by vim http://vimhelp.appspot.com/starting.txt.html#%24MYVIMRC  but on nixos  it doesn't seem to be the case as vim is wrapped (I installed vim by home-manager)
```
#!/bin/sh
exec /nix/store/g685kmsw5hxicqxpm87sx8a4bmfj0amr-vim_configurable-8.0.1257/bin/vim -u /nix/store/xrxwirnx1xkn0hv3pjy03w4fa9m1nd6m-vimrc  "$@"
```
`/nix/store/xrxwirnx1xkn0hv3pjy03w4fa9m1nd6m-vimrc` is not in the list of files parsed by $MYVIMRC so probably that's why it's not set. It would be better to wrap vim with 
```
export VIMINIT=/nix/store/xrxwirnx1xkn0hv3pjy03w4fa9m1nd6m-vimrc
exec /nix/store/g685kmsw5hxicqxpm87sx8a4bmfj0amr-vim_configurable-8.0.1257/bin/vim  "$@"
```
not to break user scripts

### Steps to reproduce
create the $HOME/.vimrc and install vim 

(my home-manager config but it's doable on nixpkgs too)
```
  programs.vim = {
    enable = true;
    settings = {
      number = true;
    };
    extraConfig = ''
      " TODO set different paths accordingly, to language server especially
      '';
  };

```
then start vim and type`:echo $MYVIMRC`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 18.03.git.1657c45 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(teto): `"nixos-17.09.2476.53e6d671a96, nixos-unstable-18.03pre123130.1bc288591ea"`
 - channels(root): `"nixos-17.09.2356.cb751f9b1c3"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34215
