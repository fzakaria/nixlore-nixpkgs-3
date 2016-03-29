From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing service doesn't work with default settings
Date: Tue, 29 Mar 2016 17:19:49 +0000
Message-ID: <14304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14304
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
  Linux gurney 4.5.0 #1-NixOS SMP Mon Mar 14 04:28:54 UTC 2016 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09.git.874c6b1 (Flounder)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  "16.09.git.874c6b1"
## Describe your issue here

syncthing service fails when enabled (`sudo systemctl status syncthing`)
### Expected result

it doesn't fail.
### Actual result

it fails.
### Steps to reproduce

services.syncthing.enable = true;

nixos-rebuild switch
### Note

it works just fine if I set user to be my user and set the dataDir to be in my home directory, which is probably what most people do. However it would be great if those were either required by some asserts, or if the default config worked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14304
