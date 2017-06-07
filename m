From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: e1000e module cannot compile with kernel-4.9.29
Date: Wed, 07 Jun 2017 08:38:43 +0000
Message-ID: <26210.c306729282@nixpkgs.nixlore.dev>
In-Reply-To: <26210@nixpkgs.nixlore.dev>
References: <26210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26210#issuecomment-306729282
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved by updating the e1000e module in hardware-configuration.nix. The relevant part of the configuration is shown below. The old version of the e1000e is not compatible with the new kernel, while the new version compiles without issues.

```
{ config, lib, pkgs, ... }:

with lib;

let
  e1000e = config.boot.kernelPackages.e1000e.overrideDerivation (attrs: {
    name = "e1000e-3.3.1";
    src = pkgs.fetchurl {
      url = "mirror://sourceforge/e1000/e1000e-3.3.5.3.tar.gz";
      sha256 = "1ajz3vdnf1y307k585w95r6jlh4ah8d74bq36gdkjl1z5hgiqi9q";
    };
  });
in {
  boot.extraModulePackages = [ e1000e ];
}
```
