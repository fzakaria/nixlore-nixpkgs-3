From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Thu, 02 Aug 2018 20:33:03 +0000
Message-ID: <44083.c410058971@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#issuecomment-410058971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44083&attempt_id=2a0113a2-8d14-4ce1-b94e-bbcff1e4a491)

The following builds were skipped because they don't evaluate on aarch64-linux: pkgsCross.raspberryPi.postgresql

Partial log (click to expand)
```
Cannot nix-instantiate `pkgsCross.raspberryPi.postgresql' because:
error: while evaluating the attribute 'buildInputs' of the derivation 'postgresql-9.6.9-armv6l-unknown-linux-gnueabihf' at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/stdenv/generic/make-derivation.nix:175:11:
while evaluating 'getOutput' at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/lib/attrsets.nix:451:23, called from undefined position:
while evaluating anonymous function at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/stdenv/generic/make-derivation.nix:113:17, called from undefined position:
while evaluating 'isDerivation' at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/lib/attrsets.nix:296:18, called from /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/top-level/splice.nix:81:12:
while evaluating the attribute 'libossp_uuid' at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/top-level/all-packages.nix:13552:3:
while evaluating 'callPackageWith' at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/lib/customisation.nix:108:35, called from /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/top-level/all-packages.nix:13552:18:
while evaluating 'makeOverridable' at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/lib/customisation.nix:67:24, called from /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/lib/customisation.nix:112:8:
attribute 'configureFlags' at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/development/libraries/libossp-uuid/default.nix:17:3 already defined at /var/lib/gc-of-borg/nix-test-rs-25/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-aarch64-community-25/pkgs/development/libraries/libossp-uuid/default.nix:13:3

```
