From: "Alexander Sosedkin" <monk@unboiled.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nixpkgs: 0.2.2 -> 0.2.3
Date: Thu, 11 Apr 2019 09:37:49 +0000
Message-ID: <59304.patch.eca006be052a@nixpkgs.nixlore.dev>
In-Reply-To: <59304@nixpkgs.nixlore.dev>
References: <59304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59304/commits/eca006be052a93643e3ca1b61072b04e73168ec5
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nixpkgs/default.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nixpkgs/default.nix b/pkgs/development/python-modules/nixpkgs/default.nix
index 3a3f03c87ba3..bfd2476c8ca9 100644
--- a/pkgs/development/python-modules/nixpkgs/default.nix
+++ b/pkgs/development/python-modules/nixpkgs/default.nix
@@ -9,23 +9,14 @@
 
 buildPythonPackage rec {
   pname = "nixpkgs";
-  version = "0.2.2";
+  version = "0.2.3";
   disabled = ! pythonAtLeast "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0gsrd99kkv99jsrh3hckz7ns1zwndi9vvh4465v4gnpz723dd6fj";
+    sha256 = "12ycbv31g4qv14aq6hfb85hhx026lgvzqfsrkpzb64na0c1yjcvn";
   };
 
-  patches = [
-    # Patch should be dropped once https://github.com/t184256/nixpkgs-python-importer/pull/7
-    # is merged and in a release
-    (fetchpatch {
-      url = "https://github.com/adisbladis/nixpkgs-python-importer/commit/749e05f1.patch";
-      sha256 = "1a72phazpqf6vf3hl3m84z9i5n6h1xpa53bqxnpsff6agxxhd21b";
-    })
-  ];
-
   buildInputs = [ pbr ];
   propagatedBuildInputs = [ pythonix ];
 
