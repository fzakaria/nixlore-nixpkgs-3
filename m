From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.mdx: init at 1.4.0; ocamlPackages.printbox: init at 0.2
Date: Wed, 19 Jun 2019 07:04:30 +0000
Message-ID: <63446.rc295148002@nixpkgs.nixlore.dev>
In-Reply-To: <63446.patch.a6fd6642460c@nixpkgs.nixlore.dev>
References: <63446@nixpkgs.nixlore.dev> <63446.patch.a6fd6642460c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63446#discussion_r295148002
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, buildDunePackage, astring, cmdliner, cppo, fmt, logs, lwt4, ocaml-migrate-parsetree, pandoc, re }:
> +
> +buildDunePackage rec {
> +  pname = "mdx";
> +  version = "1.4.0";
> +
> +  minimumOCamlVersion = "4.02.3";

Something is wrong with OCaml 4.04:

> /nix/store/cnd05hmvxdvrj5fcl54868nn24b2q815-ocaml4.04.2-mdx-1.4.0/bin/ocaml-mdx-test not found or is not a bytecode executable file

Maybe this lower-bound should be raised.

It works well with 4.03 though…
