From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dune_2: enable for OCaml < 4.07
Date: Fri, 15 May 2020 20:18:23 +0000
Message-ID: <87824.rc426027192@nixpkgs.nixlore.dev>
In-Reply-To: <87824.patch.725904a6a671@nixpkgs.nixlore.dev>
References: <87824@nixpkgs.nixlore.dev> <87824.patch.725904a6a671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87824#discussion_r426027192
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -219,7 +219,12 @@ let
>  
>      dune = callPackage ../development/tools/ocaml/dune { };
>  
> -    dune_2 = callPackage ../development/tools/ocaml/dune/2.nix { };
> +    dune_2 =
> +      if lib.versionAtLeast ocaml.version "4.7"

Should be "4.07"
