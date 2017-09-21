From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlfuse: 2.7-3 -> 2.7.1cvs5
Date: Thu, 21 Sep 2017 11:17:19 +0000
Message-ID: <29606.rc140213338@nixpkgs.nixlore.dev>
In-Reply-To: <29606.rc140090800@nixpkgs.nixlore.dev>
References: <29606@nixpkgs.nixlore.dev> <29606.rc140090800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29606#discussion_r140213338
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

Upstream considers the version is **2.7.1-cvs5**, with a dash instead of an underscore. The underscore appears only in the git tag **v2.7.1_cvs5**:
```
$ nix-build --check --option build-use-chroot true -K -A ocamlPackages.ocamlfuse 2>&1 | tee /var/tmp/nix-build.log
checking path(s) ‘/nix/store/yjwd3f799l20sl76zcqsrybjp5kgrfp4-ocamlfuse-2.7.1cvs5’
unpacking sources
unpacking source archive /nix/store/iv1ha8rbx8jmb1dimhlr8hsjxlpd2dz1-ocamlfuse-v2.7.1_cvs5-src
source root is ocamlfuse-v2.7.1_cvs5-src
/nix/store/j1ly0zzpnzb8y8ry6k4vi4prk8vwq233-set-source-date-epoch-to-latest.sh: line 7: warning: command substitution: ignored null byte in input
patching sources
configuring

Configuration:
ocamlfind: ........................................... /nix/store/ajbbfbxiglqg04m9gw31b44gy3qs5fng-ocaml-findlib-1.7.3/bin/ocamlfind
ocamlc: .............................................. /nix/store/mdq19cizkg3358xzhysfg213bamspq56-ocaml-4.02.3/bin/ocamlc.opt
ocamlopt: ............................................ /nix/store/mdq19cizkg3358xzhysfg213bamspq56-ocaml-4.02.3/bin/ocamlopt.opt
ocamlbuild: .......................................... /nix/store/mdq19cizkg3358xzhysfg213bamspq56-ocaml-4.02.3/bin/ocamlbuild
Package name: ........................................ ocamlfuse
Package version: ..................................... 2.7.1-cvs5
```
The same happens in the [OPAM package](https://opam.ocaml.org/packages/ocamlfuse/).

Is **2.7.1-cvs5** a valid version in NixOS? I think so.
```
$ nix-repl
Welcome to Nix version 1.11.15. Type :? for help.

nix-repl> :l <nixpkgs>
Added 7837 variables.

nix-repl> lib.getVersion "ocamlfuse-2.7.1-cvs5"
"2.7.1-cvs5"

nix-repl> builtins.compareVersions "ocamlfuse-2.7.1-cvs5" "ocamlfuse-2.7.2"
-1
```
Maybe we should have **2.7.1-cvs5** too.
