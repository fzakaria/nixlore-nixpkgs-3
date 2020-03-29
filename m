From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sun, 29 Mar 2020 21:36:49 +0000
Message-ID: <83111.rc399857352@nixpkgs.nixlore.dev>
In-Reply-To: <83111.rc399713774@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.rc399713774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r399857352
X-GitHub-Login: infinisil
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

@aszlig Note that IFD is a bit of a misnomer, because the same effect can happen with a `builtins.readFile <derivation>` (notably without an `import`). A better name for IFD would be "derivation-dependent evaluation"
