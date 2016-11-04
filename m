From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Fri, 04 Nov 2016 17:59:16 +0000
Message-ID: <20164.rc86600856@nixpkgs.nixlore.dev>
In-Reply-To: <20164.patch.707a3a734b8c@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev> <20164.patch.707a3a734b8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#discussion_r86600856
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -412,6 +412,11 @@ let
>        then callPackage ../development/ocaml-modules/ppx_deriving {}
>        else null;
>  
> +    ppx_import =
> +      if lib.versionAtLeast ocaml.version "4.02"

Instead of this `if`-clause, rather use `minimumSupportedOcamlVersion` in the derivation itself. (We probably should refactor all `ocamlPackages` to use this style)
