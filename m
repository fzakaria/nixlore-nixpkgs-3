From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: fix compilation on Qt 5.11
Date: Sun, 01 Jul 2018 20:32:27 +0000
Message-ID: <42842.rc199360688@nixpkgs.nixlore.dev>
In-Reply-To: <42842.rc199359714@nixpkgs.nixlore.dev>
References: <42842@nixpkgs.nixlore.dev> <42842.rc199359714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42842#discussion_r199360688
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/barrier/default.nix b/pkgs/applications/misc/barrier/default.nix
> @@ -13,9 +13,17 @@ stdenv.mkDerivation rec {
>    buildInputs = [ cmake curl xorg.libX11 xorg.libXext xorg.libXtst avahiWithLibdnssdCompat ];
>    propagatedBuildInputs = with qt5; [ qtbase ];
>  
> +  patches = [
> +    # Fix compilation on Qt 5.11

Done! Thanks for review~
