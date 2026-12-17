From: "Kyle Wanzek" <kyle@bookbub.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensearch: 3.5.0 -> 3.10.1
Date: Thu, 17 Dec 2026 16:28:48 +0000
Message-ID: <603831.patch.182b2b94e190@nixpkgs.nixlore.dev>
In-Reply-To: <603831@nixpkgs.nixlore.dev>
References: <603831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603831/commits/182b2b94e1903fa99e150bf2fd3d2ef8dcfc1ebe
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Catch up on opensearch upgrades that got neglected. Supercedes [#405763](https://github.com/NixOS/nixpkgs/pull/405763) which has been inactive.

Breaking: upgrades to using jdk25_headless instead of jre_headless as that is lagging behind (21.x currently) and upstream Opensearch bundles JDK 25. Consumers will need to adjust their override if they used `jre_headless`.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
---
 pkgs/by-name/op/opensearch/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opensearch/package.nix b/pkgs/by-name/op/opensearch/package.nix
index a9a06da64dad..a119e810f0ab 100644
--- a/pkgs/by-name/op/opensearch/package.nix
+++ b/pkgs/by-name/op/opensearch/package.nix
@@ -2,7 +2,7 @@
   coreutils,
   fetchurl,
   gnugrep,
-  jre_headless,
+  jdk25_headless,
   lib,
   makeBinaryWrapper,
   nixosTests,
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opensearch";
-  version = "3.5.0";
+  version = "3.10.1";
 
   src = fetchurl {
     url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${finalAttrs.version}/opensearch-${finalAttrs.version}-linux-x64.tar.gz";
-    hash = "sha256-0d6TQU1LTE983CsYbaK4fNuC86VAx23XD2xR6y2NuHw=";
+    hash = "sha256-f01Pp2RmG5CVs5r68AJJz33ntOT6vjj5hOlL6Tr3g0g=";
   };
 
   nativeBuildInputs = [
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    jre_headless
+    jdk25_headless
   ];
 
   installPhase = ''
@@ -46,9 +46,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [ stdenv.cc.cc ]
       }:$out/plugins/opensearch-knn/lib/" \
-      --set JAVA_HOME "${jre_headless}"
+      --set JAVA_HOME "${jdk25_headless}"
 
-    wrapProgram $out/bin/opensearch-plugin --set JAVA_HOME "${jre_headless}"
+    wrapProgram $out/bin/opensearch-plugin --set JAVA_HOME "${jdk25_headless}"
 
     rm $out/bin/opensearch-cli
 
