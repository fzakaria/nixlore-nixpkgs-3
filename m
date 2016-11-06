From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: `fetchpatch` -> `fetchurl` (followup to #20206)
Date: Sun, 06 Nov 2016 20:35:38 +0000
Message-ID: <20208.rc86695567@nixpkgs.nixlore.dev>
In-Reply-To: <20208.patch.e46e0043602d@nixpkgs.nixlore.dev>
References: <20208@nixpkgs.nixlore.dev> <20208.patch.e46e0043602d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20208#discussion_r86695567
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -21,33 +21,33 @@ stdenv.mkDerivation rec {
> [...]
> -      sha256 = "0rh8ia0wsf5yskzwdjrlbiilc9m0lq0igs42k6922pl3sa1lxzv1";
> +      sha256 = "0r80hil9k6scdjppgyljhm0s2z6c8cm259f0ic0xvxidfaim6g2r";
>      })
> -    (fetchpatch {
> +    (fetchurl {
>        url = "${p}/06-CVE-2016-5321.patch";
> -      sha256 = "0n0igfxbd3kqvvj2k2xgysrp63l4v2gd110fwkk4apfpm0hvzwh0";
> +      sha256 = "4n0igfxbd3kqvvj2k2xgysrp63l4v2gd110fwkk4apfpm0hvzwh0";

This hash is wrong. Your change here actually didn't change the output path.

I expect this "lower sensitivity" of the first character is because of nix just disregarding bits that overflow the hash length. (It's base32 and 256 = 51*5 **\+ 1**.) Maybe it would be nicer for nix to outlaw such extra bits, but I'm digressing...
