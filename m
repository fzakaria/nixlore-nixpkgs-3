From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avldrums is packaged twice
Date: Sun, 29 Mar 2020 09:25:52 +0000
Message-ID: <83649.c605608635@nixpkgs.nixlore.dev>
In-Reply-To: <83649@nixpkgs.nixlore.dev>
References: <83649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83649#issuecomment-605608635
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, lv2 in general. We should do this
```
pkgs/top-level/all-packages.nix:  avldrums-lv2 = callPackage ../applications/audio/avldrums-lv2 { };
pkgs/top-level/all-packages.nix:  rkrlv2 = callPackage ../applications/audio/rkrlv2 {};
pkgs/top-level/all-packages.nix:  sisco.lv2 = callPackage ../applications/audio/sisco.lv2 { };
pkgs/top-level/all-packages.nix:  lv2 = callPackage ../development/libraries/audio/lv2 { };
pkgs/top-level/all-packages.nix:  ams-lv2 = callPackage ../applications/audio/ams-lv2 { };
pkgs/top-level/all-packages.nix:  eteroj.lv2 = libsForQt5.callPackage ../applications/audio/eteroj.lv2 { };
pkgs/top-level/all-packages.nix:  gxmatcheq-lv2 = callPackage ../applications/audio/gxmatcheq-lv2 { };
pkgs/top-level/all-packages.nix:  gxplugins-lv2 = callPackage ../applications/audio/gxplugins-lv2 { };
pkgs/top-level/all-packages.nix:  ir.lv2 = callPackage ../applications/audio/ir.lv2 { };
pkgs/top-level/all-packages.nix:  lv2bm = callPackage ../applications/audio/lv2bm { };
pkgs/top-level/all-packages.nix:  mda_lv2 = callPackage ../applications/audio/mda-lv2 { };
pkgs/top-level/all-packages.nix:  metersLv2 = callPackage ../applications/audio/meters_lv2 { };
pkgs/top-level/all-packages.nix:  swh_lv2 = callPackage ../applications/audio/swh-lv2 { };
pkgs/top-level/all-packages.nix:  faust2lv2 = callPackage ../applications/audio/faust/faust2lv2.nix { };
```
