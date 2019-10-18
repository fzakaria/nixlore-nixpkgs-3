From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update FPGA tools
Date: Fri, 18 Oct 2019 00:24:27 +0000
Message-ID: <71238.rc336279223@nixpkgs.nixlore.dev>
In-Reply-To: <71238@nixpkgs.nixlore.dev>
References: <71238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71238#discussion_r336279223
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -3623,10 +3623,7 @@ broken-packages:
>    - clarifai
>    - CLASE
>    - clash
> -  - clash-ghc
> -  - clash-lib
>    - clash-multisignal
> -  - clash-prelude

Could you pull out these changes and send them in a different PR against the `haskel-updates` branch?

Here's a video that describes how to mark Haskell packages as unbroken:

https://discourse.nixos.org/t/video-tutorial-how-to-fix-broken-haskell-packages-in-nix/3968

(Really the only change you need to make is to not edit the hackage-packages.nix file by hand.  It gets regenerated automatically based on this configuration-hackage2nix.yaml file.)
