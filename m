From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.strict-rfc3339: modernize
Date: Tue, 04 Aug 2026 21:24:15 +0000
Message-ID: <549300.patch.7ad784d62f3c@nixpkgs.nixlore.dev>
In-Reply-To: <549300@nixpkgs.nixlore.dev>
References: <549300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549300/commits/7ad784d62f3ceb6dcd7f4f34254c88e87f91e60d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/strict-rfc3339/default.nix         | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/strict-rfc3339/default.nix b/pkgs/development/python-modules/strict-rfc3339/default.nix
index 467b09a20cb9..779f9c2ef46f 100644
--- a/pkgs/development/python-modules/strict-rfc3339/default.nix
+++ b/pkgs/development/python-modules/strict-rfc3339/default.nix
@@ -5,25 +5,26 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "strict-rfc3339";
   version = "0.7";
 
+  __structuredAttrs = true;
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-XK0Xvt/Dr1ezmdsP7TJ3Hxj8VLvZF+hVRgiGB6xeEnc=";
   };
 
   build-system = [ setuptools ];
 
-  doCheck = false;
+  doCheck = false; # no test in archive
 
   meta = {
     homepage = "https://github.com/danielrichman/strict-rfc3339";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     description = "Strict, simple, lightweight RFC3339 functions";
     maintainers = with lib.maintainers; [ vanschelven ];
   };
-}
+})
