From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to override glibc with a patch for a specific package?
Date: Tue, 13 Nov 2018 21:50:11 +0000
Message-ID: <50329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50329
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Haskell app calls `malloc_info()` for online memory usage reporting.

I have patched a bug in glibc that makes some values show up as always 0.

I would like to build _only_ my Haskell package so that it uses the patched glibc (so that I don't have to rebuild all the other packages, like Chromium, that my package merely `execve()`s).

I'm considering:
```nix
  unmodified_nixpkgs = import <nixpkgs> {};
  nixpkgs = import <nixpkgs> {
    config = {

      packageOverrides = pkgs: rec {

        glibc = pkgs.glibc.overrideAttrs (old: {
          patches = [
            ./malloc_info-Fix-missing-accounting-of-top-chunk.patch
          ];
        });
```
But my Haskell package doesn't seem to pick up this `glibc` override; it is not compiled at all.

@cleverca22 thinks it's due to https://github.com/NixOS/nixpkgs/blob/0249f7d48afcab7b8e4e73c9444718f28f5f68a2/pkgs/top-level/default.nix#L91-L97

> i think the boot on line 91 is where it makes the main stdenv, and line 94 is where your overrides come into play, too late

How can I make an override, overlay, or otherwise, to have my package use my patched glibc?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50329
