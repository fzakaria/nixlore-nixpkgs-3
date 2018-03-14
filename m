From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: get rid of platforms.allBut
Date: Wed, 14 Mar 2018 14:59:23 +0000
Message-ID: <36985.rc174489540@nixpkgs.nixlore.dev>
In-Reply-To: <36985.patch.f79f80dbf267@nixpkgs.nixlore.dev>
References: <36985@nixpkgs.nixlore.dev> <36985.patch.f79f80dbf267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36985#discussion_r174489540
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/numix-icon-theme-square/default.nix b/pkgs/data/icons/numix-icon-theme-square/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>      description = "Numix icon theme (square version)";
>      homepage = https://numixproject.org;
>      license = licenses.gpl3;
> -    platforms = with platforms; allBut darwin;
> +    platforms = platforms.linux; # Maybe other non-darwin Unix

Concretely this now is claimed not work on the BSDs, but that stdenv has bitrotted anyways.
