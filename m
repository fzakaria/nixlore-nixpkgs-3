From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unknown group plugdev" errors from pkgs.libu2f-host
Date: Wed, 25 Dec 2019 13:44:51 +0000
Message-ID: <76482.c568901270@nixpkgs.nixlore.dev>
In-Reply-To: <76482@nixpkgs.nixlore.dev>
References: <76482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76482#issuecomment-568901270
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple nixpkgs search shows there are more modules/packages using the `plugdev` group such as:

* `nixos/modules/hardware/onlykey.udev`
* `nixos/modules/hardware/openrazer.nix`
* `pkgs/tools/security/nitrokey-app/udev-rules.nix`
* `pkgs/applications/radio/hackrf/default.nix`

and upstream packages tarballs used in:

* `pkgs/development/tools/misc/openocd/default.nix`
* `pkgs/development/libraries/libftdi/1.x.nix`
* `pkgs/tools/bluetooth/openobex/default.nix`

In `pkgs/os-specific/linux/trezor-udev-rules/default.nix` we replace the the `plugdev` group with the `trezord` group.
