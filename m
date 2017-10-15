From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Pi One - ARM install.
Date: Sun, 15 Oct 2017 20:25:52 +0000
Message-ID: <29569.c336738917@nixpkgs.nixlore.dev>
In-Reply-To: <29569@nixpkgs.nixlore.dev>
References: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569#issuecomment-336738917
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry I didn't see the github notification before.

To make the ethernet interface of the orangepi pc, I'm [using megous' kernel fork](https://github.com/megous/linux/tree/orange-pi-4.13)

Here's a derivation I added to an overlay on my orange pi pc.
```nix
{ stdenv, hostPlatform, fetchurl, perl, buildLinux, fetchFromGitHub, ... } @ args:

import <nixpkgs/pkgs/os-specific/linux/kernel/generic.nix> (args // rec {
  version = "4.13.0";
  extraMeta.branch = "4.13";

  src = fetchFromGitHub {
    owner = "megous";
    repo = "linux";
    rev = "c173fe35989ed23e9f14379550a056969ef6140c";
    sha256 = "0ak6r9yvzmg0j3yh7fnm72f1h3k57gjrxy2cs0bvhi1h7lirxqcd";
  };

  kernelPatches = args.kernelPatches;

  features.iwlwifi = true;
  features.efiBootStub = false;
  features.needsCifsUtils = true;
  features.netfilterRPFilter = true;
} // (args.argsOverride or {}))
```
As described in the [repo's readme](https://github.com/megous/linux#mainline-linux-kernel-for-orange-pi-pcpc2oneplus), it should work for orange pi one.

Ethernet support was slated for 4.13, but reverted just before it was released. I haven't had time to test upstream 4.14, to see if it finally shipped.

The linux-sunxi wiki is pretty great to find informations about those boards, if you didn't know.

  * [Orange Pi PC mainline status](http://linux-sunxi.org/Orange_Pi_PC#Mainline_kernel)
  * [Orange Pi One mainline status](http://linux-sunxi.org/Orange_Pi_One#Mainline_kernel)
