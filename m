From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.deep-chainmap: use finalAttrs
Date: Tue, 29 Dec 2026 17:23:27 +0000
Message-ID: <609027.patch.3799ba1e19c0@nixpkgs.nixlore.dev>
In-Reply-To: <609027@nixpkgs.nixlore.dev>
References: <609027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609027/commits/3799ba1e19c08c853678d21a9bab590df96cf3bb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deep-chainmap/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deep-chainmap/default.nix b/pkgs/development/python-modules/deep-chainmap/default.nix
index 375bdb7d572e..e6b99941dad0 100644
--- a/pkgs/development/python-modules/deep-chainmap/default.nix
+++ b/pkgs/development/python-modules/deep-chainmap/default.nix
@@ -6,14 +6,14 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "deep-chainmap";
   version = "0.2.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "deep_chainmap";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-lrCg6GGxjq/Y3t1c1HpJuaP+XVvVrOcB5aVaem5E/I8=";
   };
 
@@ -32,4 +32,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ rehno-lindeque ];
   };
-}
+})
