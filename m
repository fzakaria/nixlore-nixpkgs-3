From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlfuse: 2.7-3 -> 2.7.1cvs5
Date: Thu, 21 Sep 2017 11:51:03 +0000
Message-ID: <29606.rc140219346@nixpkgs.nixlore.dev>
In-Reply-To: <29606.rc140090800@nixpkgs.nixlore.dev>
References: <29606@nixpkgs.nixlore.dev> <29606.rc140090800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29606#discussion_r140219346
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocamlfuse/default.nix b/pkgs/development/ocaml-modules/ocamlfuse/default.nix
> @@ -1,12 +1,13 @@
>  { stdenv, fetchFromGitHub, ocaml, camlidl, fuse, findlib }:
>  
>  stdenv.mkDerivation rec {
> -  name = "ocamlfuse-2.7-3";
> +  name = "ocamlfuse-${version}";
> +  version = "2.7.1_cvs5";

More precisely, the limitation is *no dash followed by a digit in the name itself*. For instance:
```
$ nix-repl
Welcome to Nix version 1.11.15. Type :? for help.

nix-repl> :l <nixpkgs>
Added 7837 variables.

nix-repl> builtins.parseDrvName "ocamlfuse-2.7.1-cvs5"
{ name = "ocamlfuse"; version = "2.7.1-cvs5"; }

nix-repl> builtins.parseDrvName "my-package-v2.7.1-cvs5-1.0-p3"
{ name = "my-package-v2.7.1-cvs5"; version = "1.0-p3"; }
```
