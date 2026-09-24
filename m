From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] gramps: add pythonImportsCheck and versionCheckHook
Date: Thu, 24 Sep 2026 10:48:20 +0000
Message-ID: <566475.patch.4975278b9ec0@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/4975278b9ec0a73077f157afaccd548d4dc06258
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gramps/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/gramps/default.nix b/pkgs/development/python-modules/gramps/default.nix
index 01e5e1843951..8ada53feda8e 100644
--- a/pkgs/development/python-modules/gramps/default.nix
+++ b/pkgs/development/python-modules/gramps/default.nix
@@ -3,6 +3,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  versionCheckHook,
 
   # nativeBuildInputs
   desktopToDarwinBundle,
@@ -122,6 +123,15 @@ buildPythonPackage (finalAttrs: {
   # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
   strictDeps = false;
 
+  pythonImportsCheck = [ "gramps" ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  doInstallCheck = true;
+  versionCheckKeepEnvironment = [ "HOME" ];
+
   meta = {
     description = "Genealogy software";
     mainProgram = "gramps";
