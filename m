From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix is broken when gvfs is used
Date: Wed, 28 Dec 2016 12:26:10 +0000
Message-ID: <21459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21459
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS, the current unstable channel, Nix fails to run:
```
building path(s) ‘/nix/store/fjafzzyg7d6b007af8vyxddnyn6c4cxm-nethack-3.6.0’
error: while setting up the build environment: unable to make filesystem ‘/run/user/1000/gvfs’ private: Permission denied
```
If I unmount this fs manually the problem is solved.

### Steps to reproduce

1. Boot into a DE which uses gvfs (Xfce should work);
2. Run `nix-build -A hello` where `hello` should be unavailable from the cache.

## Technical details

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 5ba7f33e3a4f8ebee9944e5e7f092edf4cb57f3e (with several seemingly unrelated patches on top).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21459
