From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Sat, 26 Nov 2016 23:18:37 +0000
Message-ID: <15043.rc89679812@nixpkgs.nixlore.dev>
In-Reply-To: <15043.rc89673601@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev> <15043.rc89673601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#discussion_r89679812
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -58,8 +69,14 @@ in let
> [...]
> +    inherit lib nixpkgsFun config;
>    } // args);
>  
> +  inherit (import ../stdenv {
> +    inherit lib allPackages system platform crossSystem config;
> +  }) stdenv;
> +
> +  pkgs = allPackages { inherit system stdenv config crossSystem platform; };

Incorporated into the commit message. Thanks.
