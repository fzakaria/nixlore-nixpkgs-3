From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build initrd (on latest unstable)
Date: Mon, 05 Mar 2018 09:50:24 +0000
Message-ID: <36330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36330
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ nixos-rebuild build 
building Nix...
building the system configuration...
warning: unknown setting 'signed-binary-caches'
these derivations will be built:
  /nix/store/7z4jv6qqqmglfpdm904v69ym4crns85q-closure-info.drv
  /nix/store/k72n0fcq1vm5rpammf4ldlbdd8cla8kb-initrd.drv
  /nix/store/c24qz73jnszzl12pnb41lna99mdy7yb6-nixos-system-lucy-18.03pre130719.a66ce38acea.drv
building path(s) ‘/nix/store/2i3vpgcimqwq2fbg7n0sgk7bqh1vpv2j-closure-info’
/nix/store/aj9rz4k3xvg8q9fzqfnb0q123707zp0n-builder: line 1: .attrs.sh: No such file or directory
builder for ‘/nix/store/7z4jv6qqqmglfpdm904v69ym4crns85q-closure-info.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/k72n0fcq1vm5rpammf4ldlbdd8cla8kb-initrd.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c24qz73jnszzl12pnb41lna99mdy7yb6-nixos-system-lucy-18.03pre130719.a66ce38acea.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/c24qz73jnszzl12pnb41lna99mdy7yb6-nixos-system-lucy-18.03pre130719.a66ce38acea.drv’ failed
```


### Steps to reproduce

I don't know. Rebuilding from latest unstable?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.19, NixOS, 18.03pre127921.9b25b9347d9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre130719.a66ce38acea"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36330
