From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 17:54:15 +0000
Message-ID: <42060.rc197885950@nixpkgs.nixlore.dev>
In-Reply-To: <42060.rc195875845@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.rc195875845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r197885950
X-GitHub-Login: Ericson2314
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

The main thing is that packages inside nixpkgs shouldn't depend on this. Maybe we can make it some sort of default overlay that the tarball job can disable?
