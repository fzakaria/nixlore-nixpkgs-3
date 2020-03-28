From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sat, 28 Mar 2020 21:51:02 +0000
Message-ID: <83111.rc399713774@nixpkgs.nixlore.dev>
In-Reply-To: <83111.patch.ccbd39103840@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.patch.ccbd39103840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r399713774
X-GitHub-Login: aszlig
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

Warning: This essentially is an import-from-derivation, so it won't build in read-only mode. Since this only constitutes an add operation, it shouldn't have that much overhead, but if it's avoidable (and I think it should be) I would probably remove it altogether.
