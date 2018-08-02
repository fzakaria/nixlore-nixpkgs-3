From: "ninjarai4" <ninjarai4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error when printing to canon printer
Date: Thu, 02 Aug 2018 00:55:13 +0000
Message-ID: <44330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44330
X-GitHub-Login: ninjarai4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to print to my Canon ImageCLASS MF8380Cdw it fails.
This is the status display from http://localhost:631/printers after I print:

Queue Name | Description | Location | Make and Model | Status
-- | -- | -- | -- | --
Canon_Canon_MF8300C_Series_UFRII_LT | Canon Canon MF8300C Series UFRII LT |   | Canon MF8300C Series UFRII LT ver.2.9 | Idle  - "src = bidiCommon.c, line = 460, err = 0¥nERROR: src = bidiCommon.c,  line = 487, err = 1¥nERROR: src = bidiCommon.c, line = 1698, err =  0¥nERROR: src = libcanon_pdlwrapper.c, line = 633, err = -1¥nError  Response:ReqNo=2, SeqNo=3,opvpErrorNo=-2"

Before printing the status just says idle.

### Steps to reproduce
Add pkgs.canon-cups-ufr2 to services.printing.drivers.
Add printer to cups.
Print.
Check http://localhost:631/printers.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre147696.7c585235ff6, nixos-master, nixos-stable-18.03.133004.a1299c9951b, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44330
