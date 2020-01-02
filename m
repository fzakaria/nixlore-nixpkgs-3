From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gflags: fix static musl build
Date: Thu, 02 Jan 2020 18:01:50 +0000
Message-ID: <76833.patch.70e4540d3b4d@nixpkgs.nixlore.dev>
In-Reply-To: <76833@nixpkgs.nixlore.dev>
References: <76833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76833/commits/70e4540d3b4d742718dfb5d9747acd9077c7aab3
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gflags/default.nix | 11 ++++++++---
 pkgs/top-level/static.nix                     |  6 ++++++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gflags/default.nix b/pkgs/development/libraries/gflags/default.nix
index 2e818ea94ea5..8342bdc284fc 100644
--- a/pkgs/development/libraries/gflags/default.nix
+++ b/pkgs/development/libraries/gflags/default.nix
@@ -1,4 +1,9 @@
-{ stdenv, fetchFromGitHub, cmake }:
+{ stdenv
+, fetchFromGitHub
+, cmake
+, enableShared ? true
+, enableStatic ? true
+}:
 
 stdenv.mkDerivation rec {
   pname = "gflags";
@@ -17,8 +22,8 @@ stdenv.mkDerivation rec {
   preConfigure = "rm BUILD";
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DBUILD_STATIC_LIBS=ON"
+    "-DBUILD_SHARED_LIBS=${if enableShared then "ON" else "OFF"}"
+    "-DBUILD_STATIC_LIBS=${if enableStatic then "ON" else "OFF"}"
   ];
 
   doCheck = false;
diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
index 687086b6ed3b..7966b8f8c7ea 100644
--- a/pkgs/top-level/static.nix
+++ b/pkgs/top-level/static.nix
@@ -176,6 +176,12 @@ in {
   cdo = super.cdo.override {
     enable_all_static = true;
   };
+
+  gflags = super.gflags.override {
+    enableStatic = true;
+    enableShared = false;
+  };
+
   gsm = super.gsm.override {
     staticSupport = true;
   };
