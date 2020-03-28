From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sat, 28 Mar 2020 23:07:29 +0000
Message-ID: <83111.rc399720345@nixpkgs.nixlore.dev>
In-Reply-To: <83111.rc399713774@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.rc399713774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r399720345
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/h2o/default.nix b/pkgs/servers/http/h2o/default.nix
> @@ -14,6 +14,15 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    (substituteAll rec {
> +      src = ./nix-store-etag.patch;
> +      nixStoreDir = builtins.storeDir;
> +      nixStoreHashLen = with stdenv.lib;
> +        stringLength (head (builtins.split "-" (baseNameOf "${src}")));

> [...] so it won't build in read-only mode.

`nix-instantiate --readonly-mode --eval -A h2o` works, nothing will build in read-only mode by definition, I assume you meant eval here?
