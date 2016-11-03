From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:38:37 +0000
Message-ID: <20090.rc86325167@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.21a191df74e9@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.21a191df74e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86325167
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uutf/default.nix b/pkgs/development/ocaml-modules/uutf/default.nix
> @@ -1,32 +1,38 @@
> -{ stdenv, fetchurl, ocaml, findlib, ocamlbuild, opam }:
> +{ stdenv, buildOcaml, fetchurl, ocaml, findlib, ocamlbuild, opam, cmdliner}:
>  let
>    pname = "uutf";
>    webpage = "http://erratique.ch/software/${pname}";
>  in
>  
> -assert stdenv.lib.versionAtLeast ocaml.version "3.12";

`minimumSupportedOcamlVersion`
