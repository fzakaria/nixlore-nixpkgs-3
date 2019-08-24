From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripasso-cursive: init unstable at 2019-08-27
Date: Sat, 24 Aug 2019 17:25:03 +0000
Message-ID: <67402.rc317369034@nixpkgs.nixlore.dev>
In-Reply-To: <67402.patch.2d36aa63fdf5@nixpkgs.nixlore.dev>
References: <67402@nixpkgs.nixlore.dev> <67402.patch.2d36aa63fdf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67402#discussion_r317369034
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ripasso/cursive.nix b/pkgs/tools/security/ripasso/cursive.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, rustPlatform, fetchFromGitHub, pkgconfig, ncurses, python3, openssl, libgpgerror, gpgme, xorg }:
> +
> +with rustPlatform;
> +buildRustPackage rec {
> +
> +  version = "b64b1d9b697b2246b96db24a9d9ae571eab839aa";
> +  name = "ripasso-cursive-${version}";

Could use the pname attribute, that will append version to it automatically. So `pname = "ripasso-cursive";`
