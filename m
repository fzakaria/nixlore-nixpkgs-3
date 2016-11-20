From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "ultrastardx" fails to build
Date: Sun, 20 Nov 2016 08:50:21 +0000
Message-ID: <20568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20568
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The "ultrastardx" derivation fails to build with
```
/tmp/nix-build-ultrastardx-1.1.drv-0/ultrastardx-1.1-src/src/lib/ffmpeg/avutil.pas(115,4) Error: User defined: Linked version of libavutil is not yet supported!
```
I noticed this when building another derivation's reverse dependencies. (portaudio)

### Steps to reproduce
```
nix-build '<nixpkgs>' -A ultrastardx
```
## Technical details

Fails on NixOS and Gentoo hosting Nix.
```
nix-env (Nix) 1.11.4
nixpkgs "17.03pre95922.13491f9"
```
* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20568
