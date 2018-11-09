From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Fri, 09 Nov 2018 00:16:58 +0000
Message-ID: <49921.rc232107006@nixpkgs.nixlore.dev>
In-Reply-To: <49921.patch.6ec1f0aacde9@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev> <49921.patch.6ec1f0aacde9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#discussion_r232107006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zmq/default.nix b/pkgs/development/ocaml-modules/zmq/default.nix
> @@ -1,9 +1,16 @@
> -{ stdenv, fetchFromGitHub, buildDunePackage, czmq, stdint }:
> +{ stdenv, fetchFromGitHub, ocaml, findlib, dune, czmq, stdint }:
>  
> -buildDunePackage rec {
> -  pname = "zmq";
> -  version = "20180726";
> +if !stdenv.lib.versionAtLeast ocaml.version "4.03"

Cannot this version constraint also be applied while still using `buildDunePackage`?
