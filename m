From: "jeaye" <contact@jeaye.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simp_le: 0.1.1 -> 0.2.0
Date: Sun, 23 Apr 2017 01:03:08 +0000
Message-ID: <25130.patch.ae878851f2bb@nixpkgs.nixlore.dev>
In-Reply-To: <25130@nixpkgs.nixlore.dev>
References: <25130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25130/commits/ae878851f2bb167f8fdfbdd694115ad2afb89d47
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release is here:
https://github.com/zenhack/simp_le/releases/tag/0.2.0

This is needed, since the existing package is broken. See this
https://github.com/kuba/simp_le/issues/120 for reference.
---
 pkgs/tools/admin/simp_le/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index b3707a4f4da0..0dca16b75025 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -2,19 +2,14 @@
 
 pythonPackages.buildPythonApplication rec {
   pname = "simp_le-client";
-  version = "0.1.1";
+  version = "0.2.0";
   name = "${pname}-${version}";
 
   src = pythonPackages.fetchPypi {
     inherit pname version;
-    sha256 = "18y8mg0s0i2bs57pi6mbkwgjlr5mmivchiyvrpcbdmkg9qlbfwaa";
+    sha256 = "1zg18jfry9mvkri3yd2f5mwfsl27ac9zmnll3bm93jb91jhd6ssh";
   };
 
-  prePatch = ''
-    substituteInPlace setup.py \
-      --replace 'acme>=0.9,<0.10' acme
-  '';
-
   checkPhase = ''
     $out/bin/simp_le --test
   '';
