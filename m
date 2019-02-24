From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Sun, 24 Feb 2019 02:02:20 +0000
Message-ID: <56199.rc259600174@nixpkgs.nixlore.dev>
In-Reply-To: <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r259600174
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -36,16 +35,16 @@ let
>      then ["virgl" "nouveau" "freedreno" "vc4" "etnaviv" "imx"]
>      else if stdenv.isAarch64
>      then ["virgl" "nouveau" "vc4" ]
> -    else ["virgl" "svga" "i915" "r300" "r600" "radeonsi" "nouveau"]);

Don't really know what to prefer here, read somewhere that the gallium driver is "unofficial" so went with the dri driver.
