From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python-polygon2: init at 2.0.7
Date: Fri, 31 Jul 2015 10:15:58 +0000
Message-ID: <9064.patch.aeb64d3c86aa@nixpkgs.nixlore.dev>
In-Reply-To: <9064@nixpkgs.nixlore.dev>
References: <9064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9064/commits/aeb64d3c86aa2480653eedd19f9c01b73e194a39
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a dependency of vpython, http://vpython.org/.
---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd91cd41c38f..3de83d74f972 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9361,6 +9361,27 @@ let
   };
 
 
+  polygon2 = pythonPackages.buildPythonPackage rec {
+    name = "polygon2-2.0.7";
+
+    disabled = isPy3k;
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/P/Polygon2/Polygon2-2.0.7.zip";
+      sha256 = "091z8m333kfsb5r6frx0v1cnhk4w85n8jrsr39pmia2q4a7kfyd7";
+    };
+
+    meta = with stdenv.lib; {
+      description = "Handles polygonal shapes in 2D";
+      homepage = http://www.j-raedler.de/projects/polygon;
+      # This package also includes a (modified) copy of 'gpc', which has its
+      # own license (free for non-commercial use), see homepage.
+      license = licenses.lgpl2;
+      maintainers = [ maintainers.bjornfor ];
+    };
+  };
+
+
   polylint = buildPythonPackage rec {
     name = "polylint-${version}";
     version = "158125c6ab";
