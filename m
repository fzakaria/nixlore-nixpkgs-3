From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: startplasmacompositor broken on Wayland session, calls start_kdeinit_wrapper from wrong package
Date: Wed, 15 Nov 2017 03:21:31 +0000
Message-ID: <31686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31686
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

startplasmacompositor starts startplasma in `plasma-workspace`, which tries to start `start_kdeinit_wrapper` but fails.

https://github.com/NixOS/nixpkgs/blob/b8abd97c3b19f172c21c9d4bb0a3357c89f3b587/pkgs/desktops/plasma-5/plasma-workspace/plasma-workspace.patch#L533 suggests it should run `start_kdeinit_wrapper` from the `kinit` package, but no. On my computer, I see `LD_BIND_NOW=true /nix/store/y70hv6w5p7yrm18782qyrfrxvx37pim0-plasma-workspace-5.11.3/lib/libexec/kf5/start_kdeinit_wrapper --kded +kcminit_startup`, which is a path that does not exist. I'm quite confused as to why it picks the wrong directory here.

### Steps to reproduce

Run startplasmacompositor on latest Nixpkgs.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.0-rc3, NixOS, 18.03.git.c7dd4db (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

(Custom nixpkgs based off of aeff3080d02ce6ac2b2ad0b0029c1388eab2d8c7 -- it doesn't touch Plasma packages)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31686
