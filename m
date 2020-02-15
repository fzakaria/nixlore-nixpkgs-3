From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 2.81a -> 2.82
Date: Sat, 15 Feb 2020 19:08:37 +0000
Message-ID: <80155.rc379849919@nixpkgs.nixlore.dev>
In-Reply-To: <80155.rc379849686@nixpkgs.nixlore.dev>
References: <80155@nixpkgs.nixlore.dev> <80155.rc379849686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80155#discussion_r379849919
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -75,7 +75,9 @@ stdenv.mkDerivation rec {
>      '';
>  
>    cmakeFlags =
> -    [ "-DWITH_MOD_OCEANSIM=ON"
> +    [
> +      "-DWITH_ALEMBIC=OFF"

It doesn't build on linux with alembic, since we don't have alembic in buildInputs.  IMHO we should just build with alembic on both linux and macos.
