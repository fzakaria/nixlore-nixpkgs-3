From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot cross-build Haskell-SDL for Android
Date: Thu, 21 Feb 2019 03:02:47 +0000
Message-ID: <56120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56120
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I’d like to use nix to develop a SDL-based Haskell app for Android, but I can’t cross-compile the Haskell SDL library.

### Steps to reproduce

```
~/build/nixpkgs $ nix-build -A pkgsCross.aarch64-android-prebuilt.haskellPackages.SDL
error: attribute 'dev' missing, at /home/jojo/build/nixpkgs/pkgs/os-specific/linux/apparmor/default.nix:87:106
(use '--show-trace' to show detailed location information)
```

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

This was originally reported as https://github.com/reflex-frp/reflex-platform/issues/454.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56120
