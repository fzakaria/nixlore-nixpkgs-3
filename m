From: "candeira" <candeira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation fault from the pan-0.139 package. Possible missing dependency.
Date: Wed, 21 Mar 2018 12:18:39 +0000
Message-ID: <37556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37556
X-GitHub-Login: candeira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The pan-0.139 package builds without gpg2, and as a result it produces a segmentation fault:
```
[nix-shell:~/pan-0.139]$ ./pan/gui/pan
sh: gpg2: command not found
Segmentation fault
```
### Steps to reproduce

The steps to reproduce happen to be the example from the "Managing Build Environments" section of the Nix guide:
```
$ nix-shell '<nixpkgs>' -A pan
[nix-shell]$ tar xf $src
[nix-shell]$ cd pan-*
[nix-shell]$ ./configure
[nix-shell]$ make
[nix-shell]$ ./pan/gui/pan
```
## Technical details
```
[kandinski@desire:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37556
