From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocaml-sqlite3: 2.0.9 -> 5.0.1
Date: Thu, 09 Jan 2020 12:16:27 +0000
Message-ID: <77295.rc364708166@nixpkgs.nixlore.dev>
In-Reply-To: <77295.patch.a1ee5cf70898@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev> <77295.patch.a1ee5cf70898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295#discussion_r364708166
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sqlite3/default.nix b/pkgs/development/ocaml-modules/sqlite3/default.nix
> @@ -1,18 +1,16 @@
> -{ stdenv, fetchurl, sqlite, ocaml, findlib, ocamlbuild, pkgconfig }:
> +{ stdenv, fetchurl, sqlite, ocaml, pkgconfig, dune-configurator, buildDune2Package }:
>  
> -stdenv.mkDerivation rec {
> -  pname = "ocaml-sqlite3";
> -  version = "2.0.9";
> +buildDune2Package rec {

```suggestion
buildDunePackage rec {
```
