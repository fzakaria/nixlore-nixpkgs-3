From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Fri, 15 Jun 2018 22:27:20 +0000
Message-ID: <42060.rc195875845@nixpkgs.nixlore.dev>
In-Reply-To: <42060.patch.2827a4f75aee@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.patch.2827a4f75aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r195875845
X-GitHub-Login: matthewbauer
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

Do people like doing this? We do it in reflex-platform & it works out nicely for convenience.

/cc @Ericson2314
