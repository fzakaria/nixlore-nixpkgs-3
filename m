From: "tasmo" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mixxx misses libmp4 for AAC or MP4 support
Date: Sat, 16 Sep 2017 14:43:14 +0000
Message-ID: <29472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29472
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While building mixxx with the sconsFlag `faad=1` ist fails with the massage:

> ERROR:root:Unmet dependency: Could not find libmp4, libmp4v2 or the libmp4v2 development headers.

### Steps to reproduce

In https://mixxx.org/wiki/doku.php/compiling_on_linux are the libraries faad2 and libmp4 mentioned as requirements. I can install faad2 but didn't find a libmp4 variant. Installing mp4v2 did not solve it.

in my `configuration.nix` I added:

``` nix
{ config, pkgs, ... }:
{
  nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: ({
      mixxx = pkgs.lib.overrideDerivation pkgs.mixxx (attrs: {
        sconsFlags = [
          "build=release"
          "qtdir=${pkgs.qt4}"
          "faad=1"
        ];
      });
    });
  };
}
```

## Technical details

* System: NixOS 17.03.1825.df7e518568 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 17.03.1825.df7e518568
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29472
