From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Racket_doesn=E2=80=99t_install_on_darwin?=
Date: Fri, 04 Jan 2019 07:45:28 +0000
Message-ID: <53389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53389
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The racket derivation claims to support darwin (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/racket/default.nix#L105), but when installing, there are many errors like

> raco setup: error: during making for <pkgs>/htdp-lib/stepper
raco setup:   ffi-lib: couldn't open "libglib-2.0.0.dylib" (dlopen(libglib-2.0.0.dylib, 6): image not found)

In https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-351469669, @gebner describes how the wrappers were added to the derivation to solve just this problem, however `LD_LIBRARY_PATH` doesn’t work on darwin. Perhaps adding `DYLD_LIBRARY_PATH` as well would fix it?

The racket-minimal derivation installs fine.

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(greg): `"darwin"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/nzp46vr21r7ha132b7spb0kgxwvwc782-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53389
