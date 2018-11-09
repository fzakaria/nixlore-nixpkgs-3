From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ammonite: add link to nixos test
Date: Fri, 09 Nov 2018 14:24:32 +0000
Message-ID: <50026.patch.9bffb4e0f532@nixpkgs.nixlore.dev>
In-Reply-To: <50026@nixpkgs.nixlore.dev>
References: <50026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50026/commits/9bffb4e0f532c4b3cd93fa79affa3d3876a758a1
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix                           | 3 ++-
 nixos/tests/ammonite.nix                    | 1 +
 pkgs/development/tools/ammonite/default.nix | 5 ++++-
 3 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index b7f8c01bb000..7a43b995e137 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -249,8 +249,9 @@ in rec {
   # Run the tests for each platform.  You can run a test by doing
   # e.g. ‘nix-build -A tests.login.x86_64-linux’, or equivalently,
   # ‘nix-build tests/login.nix -A result’.
-  tests.atd = callTest tests/atd.nix {};
   tests.acme = callTest tests/acme.nix {};
+  tests.ammonite = callTest tests/ammonite.nix {};
+  tests.atd = callTest tests/atd.nix {};
   tests.avahi = callTest tests/avahi.nix {};
   tests.beegfs = callTest tests/beegfs.nix {};
   tests.upnp = callTest tests/upnp.nix {};
diff --git a/nixos/tests/ammonite.nix b/nixos/tests/ammonite.nix
index fedfde233e8d..dbd8c2e6c4fc 100644
--- a/nixos/tests/ammonite.nix
+++ b/nixos/tests/ammonite.nix
@@ -2,6 +2,7 @@ import ./make-test.nix ({ pkgs, ...} : {
   name = "ammonite";
   meta = with pkgs.stdenv.lib.maintainers; {
     maintainers = [ nequissimus ];
+    timeout = 40;
   };
 
   nodes = {
diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index ab1f6c7706fe..e26d4c58d86b 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeWrapper, jre, gnused
+{ stdenv, lib, fetchurl, makeWrapper, jre, gnused, nixosTests
 , disableRemoteLogging ? true
 }:
 
@@ -39,5 +39,8 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.nequissimus ];
+    tests = {
+      smoke-test = nixosTests.ammonite;
+    };
   };
 }
