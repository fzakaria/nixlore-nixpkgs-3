From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opti: init at 1.0.3
Date: Fri, 30 Nov 2018 19:55:39 +0000
Message-ID: <51033.rc237984154@nixpkgs.nixlore.dev>
In-Reply-To: <51033.rc237976609@nixpkgs.nixlore.dev>
References: <51033@nixpkgs.nixlore.dev> <51033.rc237976609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51033#discussion_r237984154
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opti/default.nix b/pkgs/development/ocaml-modules/opti/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchurl, buildDunePackage }:
> +
> +buildDunePackage rec {
> +  pname = "opti";
> +  version = "1.0.3";
> +
> +  src = fetchurl {

I've checked the difference between both sources and I agree with @catern here as the released tarball has the version defined in it.

```path
diff -Naur not-generated/.gitignore generated/.gitignore
--- not-generated/.gitignore    1969-12-31 16:00:00.000000000 -0800
+++ generated/.gitignore        2018-11-30 11:35:52.149183398 -0800
@@ -0,0 +1,27 @@
[...] snipped as unimportant [...]
diff -Naur not-generated/opti.opam generated/opti.opam
--- not-generated/opti.opam     2018-11-25 00:08:19.000000000 -0800
+++ generated/opti.opam 2018-11-30 11:35:52.151183390 -0800
@@ -1,4 +1,3 @@
-version: "1.0.3"
 opam-version: "2.0"
 synopsis: "DSL to generate fast incremental C code from declarative specifications"
 description: "Generate C code to incrementally compute sums, products and other expressions, without recomputing them from scratch every time."
@@ -16,4 +15,4 @@
 build: [
   ["dune" "build" "-p" "opti" "-j" jobs]
   ["dune" "runtest" "-p" "opti" "-j" jobs] {with-test}
-]
\ No newline at end of file
+]
```
