From: "Dima" <dgoldin+github@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hadoop: fixing builds
Date: Mon, 09 Sep 2019 18:26:17 +0000
Message-ID: <68370.patch.7d4eff97c04a@nixpkgs.nixlore.dev>
In-Reply-To: <68370@nixpkgs.nixlore.dev>
References: <68370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68370/commits/7d4eff97c04af4d9b2609dd67a25389a94f03440
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some annotation processing depends on tools.jar, which is usually
shipped with JDKs. Because we symlink JRE into the JDK, a traversal
from the JRE back to the JDK becomes impossible, so some assumptions
of relative paths break.

For ZHF: https://github.com/NixOS/nixpkgs/issues/68361

Tested build for 2.7, 3.0 and 3.1
---
 pkgs/applications/networking/cluster/hadoop/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index 5fc35e6a0af1..b8f2a93d1e54 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper, pkgconfig, which, maven, cmake, jre, bash
+{ stdenv, fetchurl, makeWrapper, pkgconfig, which, maven, cmake, jre, jdk, bash
 , coreutils, glibc, protobuf2_5, fuse, snappy, zlib, bzip2, openssl, openssl_1_0_2
 }:
 
@@ -52,7 +52,14 @@ let
                 --replace '/bin/mv'       'mv'
             fi
           done
+
+          # The way we handle the Open-JDK and -JRE (symlinking jre into jdk) does not allow for
+          # the usually possible relative path traversal to JDK libraries, which part of hadoops
+          # build relies on. So we need to fix up that path to point directly to the JDK.
+          substituteInPlace hadoop-common-project/hadoop-annotations/pom.xml \
+            --replace "\''${java.home}/../lib/tools.jar" '${jdk}/lib/openjdk/lib/tools.jar'
         '';
+
         dontConfigure = true; # do not trigger cmake hook
         mavenFlags = "-Drequire.snappy -Drequire.bzip2 -DskipTests -Pdist,native -e";
         buildPhase = ''
