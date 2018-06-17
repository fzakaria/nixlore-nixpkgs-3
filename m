From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sun, 17 Jun 2018 22:59:46 +0000
Message-ID: <42122.rc195944344@nixpkgs.nixlore.dev>
In-Reply-To: <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r195944344
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
> @@ -13,7 +13,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [ ./0001-fix-prototypes.diff ];
> +
> +
> +
> +
> +  patches = [
> +     fetchurl {

You will need to wrap it in parentheses: see https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/games/holdingnuts/default.nix#L19-L22
