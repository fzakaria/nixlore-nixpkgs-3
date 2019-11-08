From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox and Linux Kernel can't compile with ccache
Date: Fri, 08 Nov 2019 09:21:54 +0000
Message-ID: <73029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73029
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Can't compile virtualbox and linux kernel with ccache enabled.
Compiling linux failed with
> Compiler lacks asm-goto support.

Compiling virtualbox failed with
> ** cannot execute ‘gcc -dumpversion’!

**To Reproduce**
Steps to reproduce the behavior:
1. Add these configuration:
```nix
  programs.ccache.enable = true;
  programs.ccache.packageNames = [ "linux_5_3" "virtualbox" ];
```
2. run `nixos-rebuild boot/build/switch`

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(mlatus): `"home-manager, nixpkgs-20.03pre200231.7827d3f4497, rolling-20.03pre200508.c4821a82f88"`
 - nixpkgs: `/home/mlatus/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73029
