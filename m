From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barrier: fix compilation on Qt 5.11
Date: Sun, 01 Jul 2018 19:59:37 +0000
Message-ID: <42842.rc199359714@nixpkgs.nixlore.dev>
In-Reply-To: <42842.patch.5aa51e54a973@nixpkgs.nixlore.dev>
References: <42842@nixpkgs.nixlore.dev> <42842.patch.5aa51e54a973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42842#discussion_r199359714
X-GitHub-Login: infinisil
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

You should add a note that this can be removed on the next version, since the commit is in master already, see https://github.com/debauchee/barrier/issues/49
