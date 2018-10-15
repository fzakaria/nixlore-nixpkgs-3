From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildLayeredImage creates skewed sized layers
Date: Mon, 15 Oct 2018 13:14:06 +0000
Message-ID: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Recently `dockerTools.buildLayeredImage` ( https://grahamc.com/blog/nix-and-layered-docker-images ) functionality was merged into master.

It creates docker images with layers of a size with a distribution that is very skewed. See below for more information.

### Steps to reproduce
```
let
  old_pkgs = import <nixpkgs> {};
  pkgs  = <snip (assumes that it points at master> ;
 inherit (pkgs) stdenv;

in pkgs.dockerTools.buildLayeredImage {
   contents =  [pkgs.bashInteractive old_pkgs.curl old_pkgs.jq old_pkgs.emacs old_pkgs.git
                old_pkgs.cacert old_pkgs.openssh old_pkgs.gnugrep
                old_pkgs.coreutils
                old_pkgs.which
                old_pkgs.nix
                old_pkgs.gnused old_pkgs.file old_pkgs.gawk];

  name = "foo/bar";
  tag = "latest";
  config.Cmd = [ "/bin/bash" ];
  maxLayers = 25;
}
```
The layers looks like:
```
b6cdec945d1b: Loading layer [==================================================>]    477MB/477MB
86e60f3ed08f: Loading layer [==================================================>]  174.1kB/174.1kB
79d24adb2c31: Loading layer [==================================================>]  348.2kB/348.2kB
9354bd19facd: Loading layer [==================================================>]  12.19MB/12.19MB
611dae553d72: Loading layer [==================================================>]  1.178MB/1.178MB
cb916eb69cd1: Loading layer [==================================================>]  71.68kB/71.68kB
ee38b4411beb: Loading layer [==================================================>]    1.7MB/1.7MB
05bad8e60f92: Loading layer [==================================================>]    809kB/809kB
d30df3eb574c: Loading layer [==================================================>]    768kB/768kB
bb3ba7943090: Loading layer [==================================================>]  40.96kB/40.96kB
e7e6d2f94b2e: Loading layer [==================================================>]  5.612MB/5.612MB
15048416f85e: Loading layer [==================================================>]  1.526MB/1.526MB
b00ca1c01fd7: Loading layer [==================================================>]    512kB/512kB
0518754facbc: Loading layer [==================================================>]  92.16kB/92.16kB
13859dfd2c8b: Loading layer [==================================================>]  266.2kB/266.2kB
e696a9248983: Loading layer [==================================================>]    256kB/256kB
560c99588b76: Loading layer [==================================================>]  81.92kB/81.92kB
dcf8aeee86d0: Loading layer [==================================================>]   51.2kB/51.2kB
9b58d0959ca7: Loading layer [==================================================>]  2.898MB/2.898MB
9caed6f91ab9: Loading layer [==================================================>]  112.6kB/112.6kB
e7379e4a6dcb: Loading layer [==================================================>]  1.352MB/1.352MB
4a5ae92f18dc: Loading layer [==================================================>]  40.96kB/40.96kB
d91816088e26: Loading layer [==================================================>]  40.96kB/40.96kB
7ddbb507422c: Loading layer [==================================================>]  21.79MB/21.79MB
```
As you can see the size is unreasonably distributed (a 477MB layer with a bunch of tiny ones).

My question is: is this the intended behavior? If not, can we have tests that make sure the distribution of the size of the layers follows a particular (statistical) distribution.

## Relevant people
@graham-at-target

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.git.08005ed (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48462
