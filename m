From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] pebble-sdk: Use fetchPypi for libpebble2.
Date: Fri, 03 Mar 2017 14:19:20 +0000
Message-ID: <23445.patch.11d01aae6628@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445/commits/11d01aae6628516f985b8eb89d53323e55bedfee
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
 
