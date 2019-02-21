From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot cross-build Haskell-OpenGL for Android
Date: Thu, 21 Feb 2019 03:07:57 +0000
Message-ID: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I’d like to use nix to develop a SDL-based Haskell app for Android, but I can’t cross-compile the Haskell OpenGL library.

### Steps to reproduce

```
~/build/nixpkgs $ nix-build -A pkgsCross.aarch64-android-prebuilt.haskellPackages.OpenGL
error: unsupported platform for Mesa
(use '--show-trace' to show detailed location information)
```

(At least this was the error message when doing this via `reflex-platform`, I cannot actually reproduce this at the moment with `nixpkgs` HEAD,  as it would require downloading 1.7GB, which the current hotel room connection does not really allow.)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-2-amd64, Debian GNU/Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
find: '/nix/var/nix/profiles/per-user': No such file or directory
```

This was originally reported as https://github.com/reflex-frp/reflex-platform/issues/455.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56121
