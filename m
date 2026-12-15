From: "Akshat Agarwal" <hey@akshat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename humancalico to akshatagarwl
Date: Tue, 15 Dec 2026 21:08:58 +0000
Message-ID: <602956.patch.4815980bedf0@nixpkgs.nixlore.dev>
In-Reply-To: <602956@nixpkgs.nixlore.dev>
References: <602956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602956/commits/4815980bedf0e2384c4e7998636dfec98878d180
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use my GitHub handle as the maintainer name and update my email.
---
 maintainers/maintainer-list.nix             | 12 ++++++------
 pkgs/by-name/ca/cargo-criterion/package.nix |  2 +-
 pkgs/by-name/ci/cilium-cli/package.nix      |  2 +-
 pkgs/by-name/do/dotenv-linter/package.nix   |  2 +-
 pkgs/by-name/hu/hubble/package.nix          |  2 +-
 pkgs/by-name/li/libnbd/package.nix          |  2 +-
 pkgs/by-name/li/libspng/package.nix         |  2 +-
 7 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 04f5fd45c6fa..476f84abf522 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1212,6 +1212,12 @@
     githubId = 786394;
     name = "Alexander Krupenkin ";
   };
+  akshatagarwl = {
+    email = "hey@akshat.dev";
+    github = "akshatagarwl";
+    githubId = 51334444;
+    name = "Akshat Agarwal";
+  };
   akshayka = {
     github = "akshayka";
     githubId = 1994308;
@@ -12152,12 +12158,6 @@
     githubId = 17255815;
     name = "hulr";
   };
-  humancalico = {
-    email = "humancalico@disroot.org";
-    github = "akshatagarwl";
-    githubId = 51334444;
-    name = "Akshat Agarwal";
-  };
   humemm = {
     email = "nixpkgs.scabbed988@passinbox.com";
     github = "humemm";
diff --git a/pkgs/by-name/ca/cargo-criterion/package.nix b/pkgs/by-name/ca/cargo-criterion/package.nix
index 5f7603e9307d..c7e0daaf9035 100644
--- a/pkgs/by-name/ca/cargo-criterion/package.nix
+++ b/pkgs/by-name/ca/cargo-criterion/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         mit
       ];
     maintainers = with lib.maintainers; [
-      humancalico
+      akshatagarwl
       matthiasbeyer
     ];
   };
diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
index b63df32c240f..216735082ba5 100644
--- a/pkgs/by-name/ci/cilium-cli/package.nix
+++ b/pkgs/by-name/ci/cilium-cli/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/cilium/cilium-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      humancalico
+      akshatagarwl
       qjoly
       ryan4yin
       maxskokov
diff --git a/pkgs/by-name/do/dotenv-linter/package.nix b/pkgs/by-name/do/dotenv-linter/package.nix
index 43f6943956cb..0335fff49229 100644
--- a/pkgs/by-name/do/dotenv-linter/package.nix
+++ b/pkgs/by-name/do/dotenv-linter/package.nix
@@ -22,6 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "dotenv-linter";
     homepage = "https://dotenv-linter.github.io";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ humancalico ];
+    maintainers = with lib.maintainers; [ akshatagarwl ];
   };
 })
diff --git a/pkgs/by-name/hu/hubble/package.nix b/pkgs/by-name/hu/hubble/package.nix
index 3d093bcd9324..85897607a15f 100644
--- a/pkgs/by-name/hu/hubble/package.nix
+++ b/pkgs/by-name/hu/hubble/package.nix
@@ -51,7 +51,7 @@ buildGoModule rec {
     changelog = "https://github.com/cilium/hubble/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      humancalico
+      akshatagarwl
       FKouhai
     ];
     mainProgram = "hubble";
diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index fca697d54722..4dcb431a6b8b 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     '';
     license = with lib.licenses; lgpl21Plus;
     maintainers = with lib.maintainers; [
-      humancalico
+      akshatagarwl
     ];
     platforms = with lib.platforms; linux ++ darwin;
     broken = buildOcamlBindings && !lib.versionAtLeast ocamlPackages.ocaml.version "4.05";
diff --git a/pkgs/by-name/li/libspng/package.nix b/pkgs/by-name/li/libspng/package.nix
index 24315abdb844..adb3f683a6ec 100644
--- a/pkgs/by-name/li/libspng/package.nix
+++ b/pkgs/by-name/li/libspng/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple, modern libpng alternative";
     homepage = "https://libspng.org/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ humancalico ];
+    maintainers = with lib.maintainers; [ akshatagarwl ];
     platforms = lib.platforms.all;
   };
 })
