From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add bisect_ppx and bisect_ppx-ocamlbuild
Date: Sat, 01 Dec 2018 17:18:13 +0000
Message-ID: <51276.rc238070163@nixpkgs.nixlore.dev>
In-Reply-To: <51276.patch.6ca50c3deb65@nixpkgs.nixlore.dev>
References: <51276@nixpkgs.nixlore.dev> <51276.patch.6ca50c3deb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51276#discussion_r238070163
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix b/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
> @@ -0,0 +1,7 @@
> +{ buildDunePackage, bisect_ppx, ocamlbuild }:
> +
> +buildDunePackage rec {
> +  inherit (bisect_ppx) version src meta;
> +  pname = "bisect_ppx-ocamlbuild";
> +  buildInputs = [ ocamlbuild ];

This input should be propagated.
