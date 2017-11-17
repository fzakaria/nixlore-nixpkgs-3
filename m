From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: getting cstdlib headers in FHS environment?
Date: Fri, 17 Nov 2017 20:13:46 +0000
Message-ID: <31774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31774
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a shell.nix with glibc, but no header files are inside /usr/include when I run nix-shell.

### Steps to reproduce
```
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "benelli-env";
  targetPkgs = pkgs: (with pkgs;
    [ db4 diffstat dos2unix gdk_pixbuf git glibc
      linuxHeaders xorg.libX11 openssl pam gnupatch
      python27Full zlib gcc5 file cpio perl gnumake
      texinfo eject ]);
  runScript = "bash";
}).env
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.57, NixOS, 17.09.2055.c19136c4c9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2055.c19136c4c9"`
 - channels(sean): `"master-18.03pre118211.7f43dd3b3b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31774
