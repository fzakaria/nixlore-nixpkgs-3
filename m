From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Thu, 12 Sep 2019 18:10:51 +0000
Message-ID: <68265.rc323879774@nixpkgs.nixlore.dev>
In-Reply-To: <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev> <68265.patch.cc5baf2d8671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#discussion_r323879774
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -180,6 +180,11 @@ in rec {
>      inherit system;
>    });
>  
> +  sd_image_raspberrypi4 = forMatchingSystems [ "armv7l-linux" "aarch64-linux" ] (system: makeSdImage {

Considering the `config.txt` enforces a 64 bit boot, we should remove `armv7l-linux` from the systems this will build for. Unless, which would be acceptable, the image builder is adapted to also build an armv7l image, though I personally think there's less value in having a lesser tested armv7l image.
