From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Sun, 01 Jul 2018 21:25:38 +0000
Message-ID: <42060.rc199362009@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc195875845@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc195875845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r199362009
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31,6 +31,11 @@ with pkgs;
>      then pkgsi686Linux.callPackage
>      else throw "callPackage_i686 not supported on system '${stdenv.system}'";
>  
> +  # Useful attribute of systems to cross compile to.
> +  pkgsCross = lib.mapAttrs (n: crossSystem:
> +              nixpkgsFun { inherit crossSystem; })
> +              lib.systems.examples;

:+1:

Maybe this should be split off from the rest of PR? :innocent: 

Seems review-able and useful independently :).
