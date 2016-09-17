From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-fonts: 2015-11-18 -> 2016-08-30
Date: Sat, 17 Sep 2016 19:55:57 +0000
Message-ID: <18499.rc79290869@nixpkgs.nixlore.dev>
In-Reply-To: <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
References: <18499@nixpkgs.nixlore.dev> <18499.patch.c015c2910693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18499#discussion_r79290869
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -18,10 +20,6 @@ stdenv.mkDerivation rec {
>      chmod -x $dest/*.ttf
>    '';
>  
> -  outputHashAlgo = "sha256";
> -  outputHashMode = "recursive";
> -  outputHash = "0q03gg0sh2mljlbmhamnxz28d13znh9dzca84p554s7pwg6z4wca";

The remaining duplicates are:
- ./ofl/alefhebrew/Alef-Bold.ttf and ./ofl/alef/Alef-Bold.ttf
- ./ofl/alefhebrew/Alef-Regular.ttf and ./ofl/alef/Alef-Regular.ttf
- ./ofl/mrbedfort/MrBedfort-Regular.ttf and ./ofl/mrbedford/MrBedfort-Regular.ttf
- ./ofl/siemreap/Siemreap.ttf and ./ofl/siamreap/Siemreap.ttf
- ./ofl/terminaldosislight/TerminalDosis-Light.ttf and ./ofl/terminaldosis/TerminalDosis-Light.ttf

I believe the latest commit should be reproducible now.
