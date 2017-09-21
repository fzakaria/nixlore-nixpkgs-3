From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlfuse: 2.7-3 -> 2.7.1cvs5
Date: Thu, 21 Sep 2017 08:47:02 +0000
Message-ID: <29606.rc140182483@nixpkgs.nixlore.dev>
In-Reply-To: <29606.rc140090800@nixpkgs.nixlore.dev>
References: <29606@nixpkgs.nixlore.dev> <29606.rc140090800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29606#discussion_r140182483
X-GitHub-Login: Mic92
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

I think I was wrong in this case:
```console
$ nix-repl
nix-repl> :l <nixpkgs>
nix-repl> lib.getVersion "ocamlfuse-2.7.1_cvs5"
"2.7.1_cvs5"
nix-repl> lib.getVersion "ocamlfuse-2.7.1cvs5"
"2.7.1cvs5"
nix-repl> builtins.compareVersions "ocamlfuse-2.7.1cvs5" "ocamlfuse-2.7.2"
-1
nix-repl> builtins.compareVersions "ocamlfuse-2.7.1_cvs5" "ocamlfuse-2.7.2"
-1
```
both works.
