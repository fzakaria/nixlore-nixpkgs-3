From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebpush: 2.4.0 -> 2.5.0
Date: Tue, 11 Aug 2026 22:05:55 +0000
Message-ID: <551643.patch.cf6ca706e203@nixpkgs.nixlore.dev>
In-Reply-To: <551643@nixpkgs.nixlore.dev>
References: <551643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551643/commits/cf6ca706e2033019f1b8029498735144fb433717
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywebpush/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pywebpush/default.nix b/pkgs/development/python-modules/pywebpush/default.nix
index f88377727df7..1b4a017f4423 100644
--- a/pkgs/development/python-modules/pywebpush/default.nix
+++ b/pkgs/development/python-modules/pywebpush/default.nix
@@ -10,17 +10,16 @@
   pytestCheckHook,
   requests,
   setuptools,
-  six,
 }:
 
 buildPythonPackage rec {
   pname = "pywebpush";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-USWUzFeaKoeO1VjnVYb6OxX1IYEfDDsdRnGpptj0FHI=";
+    hash = "sha256-gmD45C1w7ZWjvQBSf/y0O1s9+Jg6SkiwWf4psG3D2Sw=";
   };
 
   build-system = [ setuptools ];
@@ -31,7 +30,6 @@ buildPythonPackage rec {
     http-ece
     py-vapid
     requests
-    six
   ];
 
   nativeCheckInputs = [
