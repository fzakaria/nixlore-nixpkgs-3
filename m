From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix for running Django on Darwin/macOS
Date: Thu, 27 Jul 2017 13:03:57 +0000
Message-ID: <27685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27685
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The latest python Django versions (1.10/1.11) are dependent on GEOS/GDAL.
The existing patch script `1.10-gis-libs.template.patch` hardcodes a `.so` library as default path, but this should be `.dylib` libraries on Darwin.
The attached 'patch to the patch' fixes this.


### Steps to reproduce

Install Django package on Darwin.

## Technical details

* System: (macOS Sierra 10.12.6)
* Nix version: (nix-env (Nix) 1.11.13)
* Nixpkgs version: ("17.09pre111304.5328102325")
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27685
