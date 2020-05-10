From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-drive-ocamlfuse: 0.7.2 -> 0.7.21
Date: Sun, 10 May 2020 10:41:33 +0000
Message-ID: <86469.rc422625498@nixpkgs.nixlore.dev>
In-Reply-To: <86469.rc421771587@nixpkgs.nixlore.dev>
References: <86469@nixpkgs.nixlore.dev> <86469.rc421771587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86469#discussion_r422625498
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
> @@ -1,22 +1,17 @@
> -{ stdenv, fetchFromGitHub, ocaml, camlidl, fuse, findlib }:
> +{ stdenv, buildDunePackage, fetchFromGitHub, camlidl, fuse }:
>  
> -stdenv.mkDerivation rec {
> +buildDunePackage {
>    pname = "ocamlfuse";
> -  version = "2.7.1_cvs5";
> +  version = "e35e76b";

The problem with making up our own is that it may be used by upstream in the future and refer to something else, especially `2.7.1_cvs7` or similar, but maybe `2.7.1_cvs6_e35e76b` could work?
