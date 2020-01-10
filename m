From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocaml-sqlite3: 2.0.9 -> 5.0.1
Date: Fri, 10 Jan 2020 09:24:32 +0000
Message-ID: <77295.rc365139686@nixpkgs.nixlore.dev>
In-Reply-To: <77295.patch.a1ee5cf70898@nixpkgs.nixlore.dev>
References: <77295@nixpkgs.nixlore.dev> <77295.patch.a1ee5cf70898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77295#discussion_r365139686
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sqlite3/default.nix b/pkgs/development/ocaml-modules/sqlite3/default.nix
> @@ -1,24 +1,21 @@
> [...]
> +{ lib, fetchurl, sqlite, pkgconfig, buildDunePackage }:
>  
> -stdenv.mkDerivation rec {
> -  pname = "ocaml-sqlite3";
> -  version = "2.0.9";
> +buildDunePackage rec {
> +  pname = "sqlite3";
> +  version = "5.0.1";

```suggestion
  minimumOCamlVersion = "4.05";

```
