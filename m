From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 2.81a -> 2.82
Date: Sat, 15 Feb 2020 19:04:15 +0000
Message-ID: <80155.rc379849686@nixpkgs.nixlore.dev>
In-Reply-To: <80155.patch.128c99978dcf@nixpkgs.nixlore.dev>
References: <80155@nixpkgs.nixlore.dev> <80155.patch.128c99978dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80155#discussion_r379849686
X-GitHub-Login: lsix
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

Given that this works fine on linux with alembic (according to the comment in commits message for ac560382c5fe69b8b5375a44117da99a35cbf8a6), I would suggest that this option is set somewhere around line 101 in the darwin specific build flags.
