From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] pebble-sdk: Use fetchPypi for libpebble2.
Date: Sat, 17 Feb 2018 20:26:16 +0000
Message-ID: <35083.patch.df7b3367bff4@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/df7b3367bff4e554393acbb150f62688258b9b7f
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR comment, c0bw3b.
---
 pkgs/development/mobile/pebblesdk/pebble-libs.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
index e6ea05e49ec4..8826e0abdb57 100644
--- a/pkgs/development/mobile/pebblesdk/pebble-libs.nix
+++ b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
@@ -1,10 +1,12 @@
 { pkgs, python27Packages }:
 
 rec {
-  libpebble2 = python27Packages.buildPythonPackage {
-    name = "libpebble2-0.0.26";
-    src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/17/1c/0625cca1b3ef9e0c0b9cc2ab5bb5e496e0e43fd3d4f72d1b011158f81346/libpebble2-0.0.26.tar.gz";
+  libpebble2 = python27Packages.buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "libpebble2";
+    version = "0.0.26";
+    src = python27Packages.fetchPypi {
+      inherit pname version;
       sha256 = "16n69xxma7k8mhl8birdwa0fsqvf902g08s80mjb477s4dcxrvaz";
     };
 
