From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 21:49:18 +0000
Message-ID: <53769.c453266831@nixpkgs.nixlore.dev>
In-Reply-To: <53769@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#issuecomment-453266831
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you don't need unzip:
```diff
diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
index aa30cbfc5ca..c45a577fc60 100644
--- a/pkgs/applications/science/biology/bftools/default.nix
+++ b/pkgs/applications/science/biology/bftools/default.nix
@@ -1,12 +1,12 @@
-{ stdenv, lib, makeWrapper, fetchurl, unzip, openjdk }:
+{ stdenv, lib, makeWrapper, fetchzip, unzip, openjdk }:

 stdenv.mkDerivation rec {
   name = "bftools-${version}";
   version = "5.9.2";

-  src = fetchurl {
+  src = fetchzip {
     url = "http://downloads.openmicroscopy.org/bio-formats/${version}/artifacts/bftools.zip";
-    sha256 = "02x8p07z7js41kgiblkr9k8v9v4ka8rm7pg3f1vy9s5p6hmpfvnx";
+    sha256 = "08lmbg3kfxh17q6548il0i2h3f9a6ch8r0r067p14dajhzfpjyqj";
   };

   installPhase = ''
@@ -20,8 +20,6 @@ stdenv.mkDerivation rec {
     done
   '';

-  buildInputs = [ unzip ];
-
   nativeBuildInputs = [ makeWrapper ];

   meta = with stdenv.lib; {

```
