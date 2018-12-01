From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add bisect_ppx and bisect_ppx-ocamlbuild
Date: Sat, 01 Dec 2018 01:47:46 +0000
Message-ID: <51276.rc238046890@nixpkgs.nixlore.dev>
In-Reply-To: <51276.patch.6ca50c3deb65@nixpkgs.nixlore.dev>
References: <51276@nixpkgs.nixlore.dev> <51276.patch.6ca50c3deb65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51276#discussion_r238046890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix b/pkgs/development/ocaml-modules/bisect_ppx-ocamlbuild/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub, ocaml, dune, findlib, ocamlbuild }:
> +
> +let version = "1.4.0"; in
> +
> +stdenv.mkDerivation {

We have now a `buildDunePackage` since https://github.com/NixOS/nixpkgs/pull/49684
