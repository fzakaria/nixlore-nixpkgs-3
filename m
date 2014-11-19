From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/80] docbook5: Install a catalog.xml
Date: Wed, 19 Nov 2014 17:06:45 +0000
Message-ID: <5052.patch.9adc6fe27666@nixpkgs.nixlore.dev>
In-Reply-To: <5052@nixpkgs.nixlore.dev>
References: <5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5052/commits/9adc6fe2766669330c5287a276e93c4777fed902
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sgml+xml/schemas/docbook-5.0/builder.sh   | 17 -----------
 .../sgml+xml/schemas/docbook-5.0/default.nix  | 28 +++++++++++++++++--
 2 files changed, 25 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/data/sgml+xml/schemas/docbook-5.0/builder.sh

diff --git a/pkgs/data/sgml+xml/schemas/docbook-5.0/builder.sh b/pkgs/data/sgml+xml/schemas/docbook-5.0/builder.sh
deleted file mode 100644
index 96ad77eaa57c..000000000000
--- a/pkgs/data/sgml+xml/schemas/docbook-5.0/builder.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-source $stdenv/setup
-
-unpackFile $src
-
-cd docbook-*
-
-mkdir -p $out/xml/rng
-cp -prv rng $out/xml/rng/docbook
-
-mkdir -p $out/xml/dtd
-cp -prv dtd $out/xml/dtd/docbook
-
-mkdir -p $out/share/doc
-cp -prv docs $out/share/doc/docbook
-
-mkdir -p $out/share/docbook
-cp -prv tools $out/share/docbook/
diff --git a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix b/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
index 1e0103a93059..a9d09945d7ff 100644
--- a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
+++ b/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
@@ -1,13 +1,35 @@
-{stdenv, fetchurl, unzip}:
+{ lib, stdenv, fetchurl, unzip }:
 
 stdenv.mkDerivation {
   name = "docbook5-5.0";
-  builder = ./builder.sh;
 
   src = fetchurl {
     url = http://www.docbook.org/xml/5.0/docbook-5.0.zip;
     sha256 = "13i04dkd709f0p5f2413sf2y9321pfi4y85ynf8wih6ryphnbk9x";
   };
 
-  buildInputs = [unzip];
+  buildInputs = [ unzip ];
+
+  installPhase =
+    ''
+      dst=$out/share/xml/docbook-5.0
+      mkdir -p $dst
+      cp -prv * $dst/
+
+      substituteInPlace $dst/catalog.xml --replace 'uri="' "uri=\"$dst/"
+
+      rm -rf $dst/docs $dst/ChangeLog
+
+      # Backwards compatibility. Will remove eventually.
+      mkdir -p $out/xml/rng $out/xml/dtd
+      ln -s $dst/rng $out/xml/rng/docbook
+      ln -s $dst/dtd $out/xml/dtd/docbook
+    '';
+
+  meta = {
+    description = "Schemas for DocBook 5.0, a semantic markup language for technical documentation";
+    homepage = http://docbook.org/xml/5.0/;
+    maintainers = [ lib.maintainers.eelco ];
+    platforms = lib.platforms.all;
+  };
 }
