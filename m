From: "Yann Hodique" <hodiquey@vmware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bazel: 0.4.5 -> 0.5.3
Date: Wed, 02 Aug 2017 05:04:33 +0000
Message-ID: <27861.patch.3db6ea006f78@nixpkgs.nixlore.dev>
In-Reply-To: <27861@nixpkgs.nixlore.dev>
References: <27861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27861/commits/3db6ea006f788650beee89b5d07c5cc609390314
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/default.nix    | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index dcdc55f0aef3..4f9c7c84a933 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -1,8 +1,23 @@
-{ stdenv, fetchurl, jdk, zip, unzip, bash, makeWrapper, which }:
+{ stdenv, fetchurl, jdk, zip, unzip, bash, makeWrapper, which, coreutils, symlinkJoin }:
+
+let
+  bashEnv =
+    symlinkJoin {
+      name = "bazel-bash-env";
+      paths = [ coreutils ];
+      buildInputs = [ makeWrapper ];
+      postBuild = ''
+        makeWrapper "${bash}/bin/bash" "$out/bin/bash" \
+          --argv0 '$0' \
+          --prefix PATH : "$out/bin"
+      '';
+    };
+
+in
 
 stdenv.mkDerivation rec {
 
-  version = "0.4.5";
+  version = "0.5.3";
 
   meta = with stdenv.lib; {
     homepage = http://github.com/bazelbuild/bazel/;
@@ -16,14 +31,16 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    sha256 = "0asmq3kxnl4326zhgh13mvcrc8jvmiswjj4ymrq0943q4vj7nwrb";
+    sha256 = "0csk3jzi3dvs24y9cmhlsbjyfv5pqddnqqkx3ywza58b1a4cbdbn";
   };
 
   sourceRoot = ".";
 
+  # bazel expects bash to find coreutils when starting from an empty environment
   postPatch = ''
+
     for f in $(grep -l -r '#!/bin/bash'); do
-      substituteInPlace "$f" --replace '#!/bin/bash' '#!${bash}/bin/bash'
+      substituteInPlace "$f" --replace '#!/bin/bash' '#!'${bashEnv}/bin/bash
     done
     for f in \
       src/main/java/com/google/devtools/build/lib/analysis/CommandHelper.java \
@@ -31,7 +48,7 @@ stdenv.mkDerivation rec {
       src/main/java/com/google/devtools/build/lib/bazel/rules/sh/BazelShRuleClasses.java \
       src/main/java/com/google/devtools/build/lib/rules/cpp/LinkCommandLine.java \
       ; do
-      substituteInPlace "$f" --replace /bin/bash ${bash}/bin/bash
+      substituteInPlace "$f" --replace /bin/bash ${bashEnv}/bin/bash
     done
   '';
 
