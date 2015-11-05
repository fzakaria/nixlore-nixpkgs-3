From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] add pythonPackages.rpdb
Date: Thu, 05 Nov 2015 18:47:00 +0000
Message-ID: <10839.patch.ed08b1059598@nixpkgs.nixlore.dev>
In-Reply-To: <10839@nixpkgs.nixlore.dev>
References: <10839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10839/commits/ed08b10595989938ac1e74aad3e486b6852c6fa7
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f497ba1d0811..5b6d9fe308e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20908,6 +20908,21 @@ in modules // {
     };
   };
 
+  rpdb = buildPythonPackage rec {
+    name = "rpdb-0.1.5";
+
+    src = pkgs.fetchurl {
+      url = "http://pypi.python.org/packages/source/r/rpdb/${name}.tar.gz";
+      sha256 = "0rql1hq3lziwcql0h3dy05w074cn866p397ng9bv6qbz85ifw1bk";
+    };
+
+    meta = {
+      description = "pdb wrapper with remote access via tcp socket";
+      homepage = https://github.com/tamentis/rpdb;
+      license = licenses.bsd2;
+    };
+  };
+
 
   grequests = buildPythonPackage rec {
     name = "grequests-0.2.0";
