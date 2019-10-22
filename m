From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: 1.10.1.469 -> 1.10.1.478
Date: Tue, 22 Oct 2019 09:20:42 +0000
Message-ID: <71647.patch.f171d95a77c5@nixpkgs.nixlore.dev>
In-Reply-To: <71647@nixpkgs.nixlore.dev>
References: <71647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71647/commits/f171d95a77c59b7039406ab75c969030fc525519
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removes the `prefix` output, since it is not really necessary
---
 pkgs/development/interpreters/clojure/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
index b5a7c2b467ef..33d523462e99 100644
--- a/pkgs/development/interpreters/clojure/default.nix
+++ b/pkgs/development/interpreters/clojure/default.nix
@@ -2,25 +2,23 @@
 
 stdenv.mkDerivation rec {
   pname = "clojure";
-  version = "1.10.1.469";
+  version = "1.10.1.478";
 
   src = fetchurl {
     url = "https://download.clojure.org/install/clojure-tools-${version}.tar.gz";
-    sha256 = "0hpb6rixmgllss69vl9zlpb41svm4mx4xmfbq1q7y12jsxckzgpq";
+    sha256 = "0q30pxbrmapb1vv0abyagkfnm29h975wki3x94nmdrasxlgz6jac";
   };
 
   buildInputs = [ makeWrapper ];
 
-  outputs = [ "out" "prefix" ];
-
   installPhase = let
     binPath = stdenv.lib.makeBinPath [ rlwrap jdk11 ];
   in ''
-    mkdir -p $prefix/libexec
-    cp clojure-tools-${version}.jar $prefix/libexec
-    cp example-deps.edn $prefix
+    mkdir -p $out/libexec
+    cp clojure-tools-${version}.jar $out/libexec
+    cp example-deps.edn $out
 
-    substituteInPlace clojure --replace PREFIX $prefix
+    substituteInPlace clojure --replace PREFIX $out
 
     install -Dt $out/bin clj clojure
     wrapProgram $out/bin/clj --prefix PATH : $out/bin:${binPath}
