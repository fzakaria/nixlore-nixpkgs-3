From: "Christopher Poole" <mail@christopherpoole.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] Added the envisage Python package.
Date: Thu, 09 Oct 2014 07:08:32 +0000
Message-ID: <4430.patch.d8c3c8bad3f8@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430/commits/d8c3c8bad3f86b69421d35ac7d0ee31cd85b94ac
X-GitHub-Login: christopherpoole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff22ef7206d5..cad0ec688e63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2200,6 +2200,18 @@ let
   };
 
 
+  envisage = buildPythonPackage {
+    name = "envisage";
+    version = "4.4.0";
+    src = fetchurl {
+      url = "https://pypi.python.org/packages/source/e/envisage/envisage-4.4.0.tar.gz";
+      md5 = "35547a7b5736de292a264cba4326bca4";
+    };
+    buildInputs = [ traitsui apptools ];
+    propagatedBuildInputs = [ traitsui apptools ];
+  };
+
+
   evdev = buildPythonPackage rec {
     version = "0.4.6";
     name = "evdev-${version}";
