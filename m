From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages_latest.phylogenetics: init at unstable-2019-11-15
Date: Fri, 06 Dec 2019 17:12:46 +0000
Message-ID: <74837.rc354939290@nixpkgs.nixlore.dev>
In-Reply-To: <74837.rc354912241@nixpkgs.nixlore.dev>
References: <74837@nixpkgs.nixlore.dev> <74837.rc354912241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74837#discussion_r354939290
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -291,6 +295,10 @@ let
>  
>      gmap = callPackage ../development/ocaml-modules/gmap { };
>  
> +    gnuplot = callPackage ../development/ocaml-modules/gnuplot {
> +      inherit (pkgs) gnuplot;

The `ocamlPackages.metrics-unix` package takes as input `gnuplot` from the main package set. This PR changes this input: it gives `ocamlPackages.gnuplot` instead of `pkgs.gnuplot`.
