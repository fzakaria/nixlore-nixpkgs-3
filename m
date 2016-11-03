From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:39:03 +0000
Message-ID: <20090.rc86325240@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.d8686b4949b4@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.d8686b4949b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86325240
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/nocrypto/default.nix b/pkgs/development/ocaml-modules/nocrypto/default.nix
> @@ -1,28 +1,33 @@
> -{ stdenv, fetchzip, ocaml, findlib, cstruct, type_conv, zarith, ounit }:
> +{ stdenv, buildOcaml, fetchFromGitHub, ocaml, findlib, cstruct, type_conv, zarith, ounit, ocaml_oasis, ppx_sexp_conv, lwt ? null}:
>  
>  assert stdenv.lib.versionAtLeast ocaml.version "4.01";

`minimumSupportedOcamlVersion`
