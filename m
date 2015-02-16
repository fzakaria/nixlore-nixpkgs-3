From: "Marcell Vazquez-Chanlatte" <mvc@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added python package funcy-1.4
Date: Mon, 16 Feb 2015 06:20:12 +0000
Message-ID: <6361.patch.5c62f143c162@nixpkgs.nixlore.dev>
In-Reply-To: <6361@nixpkgs.nixlore.dev>
References: <6361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6361/commits/5c62f143c162a1b9c8a2866c068e660670c8f157
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5be04dac4a9b..8b2721e28fdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13410,4 +13410,20 @@ let
     };
   };
 
+  funcy = buildPythonPackage rec {
+    name = "funcy-1.4";
+
+    src = pkgs.fetchurl {
+        url = "https://github.com/Suor/funcy/archive/1.4.tar.gz";
+        sha256 = "694e29aa67d03a6ab006f1854740b65f4f87e581afb33853f80e647ddb5f24e7";
+    };
+
+    meta = with stdenv.lib; {
+      description = "Collection of fancy functional tools focused on practicality.";
+      homepage = "http://funcy.readthedocs.org/";
+      license = stdenv.lib.licenses.bsd3;
+    };
+  };
+
+
 }); in pythonPackages
