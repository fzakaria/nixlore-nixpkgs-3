From: "Benjamin Andresen" <b@lambda.icu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] babashka: utf8 + nativeBuildinputs fix
Date: Sun, 05 Apr 2020 12:53:22 +0000
Message-ID: <84350.patch.a7f59a59469f@nixpkgs.nixlore.dev>
In-Reply-To: <84350@nixpkgs.nixlore.dev>
References: <84350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84350/commits/a7f59a59469ffc4644db48bd12eade410501f9aa
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

utf8: see borkdude/babashka/issues/359
nativeBuildinputs: this PR's review
---
 pkgs/development/interpreters/clojure/babashka.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/babashka.nix b/pkgs/development/interpreters/clojure/babashka.nix
index 6d75ec17a758..7f94a0695d4e 100644
--- a/pkgs/development/interpreters/clojure/babashka.nix
+++ b/pkgs/development/interpreters/clojure/babashka.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, graalvm8 }:
+{ stdenv, fetchurl, graalvm8, glibcLocales }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
@@ -18,7 +18,8 @@ stdenv.mkDerivation rec {
 
   dontUnpack = true;
 
-  buildInputs = [ graalvm8 ];
+  LC_ALL = "en_US.UTF-8";
+  nativeBuildInputs = [ graalvm8 glibcLocales ];
 
   buildPhase = ''
     native-image \
