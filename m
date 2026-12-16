From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] various: fetchFromGitea with domain=codeberg.org -> fetchFromCodeberg
Date: Wed, 16 Dec 2026 14:11:13 +0000
Message-ID: <603208.patch.982aa09d3780@nixpkgs.nixlore.dev>
In-Reply-To: <603208@nixpkgs.nixlore.dev>
References: <603208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603208/commits/982aa09d37806b2a67e3f99492dbb1e172759114
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit b7967ee7ceb9e22f992b5bbdd769903f19ea16d5)
---
 pkgs/by-name/bo/bootvine/package.nix                | 5 ++---
 pkgs/by-name/gt/gtk-nocsd/package.nix               | 6 ++----
 pkgs/development/python-modules/reinkpy/default.nix | 5 ++---
 3 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index 4dd155f425e2..29ef1cae3890 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   rustPlatform,
-  fetchFromGitea,
+  fetchFromCodeberg,
   pkg-config,
   dbus,
   systemdLibs,
@@ -15,8 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.1.5";
   __structuredAttrs = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "wvhulle";
     repo = "bootvine";
     tag = "v${finalAttrs.version}";
diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
index b79ef0c7107f..adfcc7a57fe9 100644
--- a/pkgs/by-name/gt/gtk-nocsd/package.nix
+++ b/pkgs/by-name/gt/gtk-nocsd/package.nix
@@ -3,9 +3,8 @@
   stdenv,
   libadwaita,
   glib,
-  patchelf,
   pkg-config,
-  fetchFromGitea,
+  fetchFromCodeberg,
   nix-update-script,
 }:
 
@@ -16,8 +15,7 @@ stdenv.mkDerivation rec {
   __structuredAttrs = true;
   strictDeps = true;
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "MorsMortium";
     repo = "GTK-NoCSD";
     tag = version;
diff --git a/pkgs/development/python-modules/reinkpy/default.nix b/pkgs/development/python-modules/reinkpy/default.nix
index f3c6437dbbac..6ee8bde36804 100644
--- a/pkgs/development/python-modules/reinkpy/default.nix
+++ b/pkgs/development/python-modules/reinkpy/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   pythonOlder,
-  fetchFromGitea,
+  fetchFromCodeberg,
   setuptools,
   setuptools-scm,
   pyusb,
@@ -17,8 +17,7 @@ buildPythonPackage {
   pyproject = true;
   disabled = pythonOlder "3.11";
 
-  src = fetchFromGitea {
-    domain = "codeberg.org";
+  src = fetchFromCodeberg {
     owner = "atufi";
     repo = "reinkpy";
     rev = "56af2c8277059f3ddccd9e4b9b51cfac65569531";
