From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages: jackline: switch to mirage-crypto and update dependencies
Date: Tue, 14 Apr 2020 18:50:37 +0000
Message-ID: <85142.rc408360222@nixpkgs.nixlore.dev>
In-Reply-To: <85142.rc408266199@nixpkgs.nixlore.dev>
References: <85142@nixpkgs.nixlore.dev> <85142.rc408266199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85142#discussion_r408360222
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -719,6 +719,8 @@ let
>  
>      ounit = callPackage ../development/ocaml-modules/ounit { };
>  
> +    ounit2 = callPackage ../development/ocaml-modules/ounit2 { };

Yeah, but currently that would break a lot of packages that still depend on "oUnit". I guess it would be worth it to transition, but not sure, if it makes more sense to switch right away and patch packages or keep both versions for now and update as packages update.
