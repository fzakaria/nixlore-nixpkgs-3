From: "Marius Bakke" <m.bakke@warwick.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python-linecache2: init at 1.0.0
Date: Sun, 30 Aug 2015 09:47:25 +0000
Message-ID: <9549.patch.3ca9c973d557@nixpkgs.nixlore.dev>
In-Reply-To: <9549@nixpkgs.nixlore.dev>
References: <9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9549/commits/3ca9c973d557bae99685dc85ae66acf7f0a501b1
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cd3d383aa29d..164bc95fade4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4059,6 +4059,21 @@ let
     };
   };
 
+  linecache2 = buildPythonPackage rec {
+    name = "linecache2-1.0.0";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/l/linecache2/${name}.tar.gz";
+      md5 = "7b25d0289ec36bff1f9e63c4329ce65c";
+    };
+    doCheck = false;
+    buildInputs = with pythonPackages; [ pbr ] ++
+      stdenv.lib.optional doCheck [ unittest2 fixtures ];
+    meta = {
+      description = "Backports of the linecache module";
+      homepage =  https://github.com/testing-cabal/linecache2;
+    };
+  };
+
   logilab_astng = buildPythonPackage rec {
     name = "logilab-astng-0.24.3";
 
