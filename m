From: "tinkerthaler" <tinkerthaler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add PyChart 1.39 as pychart in the Python packages
Date: Sun, 18 Jan 2015 16:14:23 +0000
Message-ID: <5826.patch.7d8ebab81916@nixpkgs.nixlore.dev>
In-Reply-To: <5826@nixpkgs.nixlore.dev>
References: <5826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5826/commits/7d8ebab81916cdd57594784d261b6fc9f8ffb6d4
X-GitHub-Login: tinkerthaler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d53d4ebfada0..1000e0bc2339 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12771,4 +12771,19 @@ let
     };
   };
 
+  pychart = buildPythonPackage rec {
+    name = "pychart-1.39";
+
+    src = pkgs.fetchurl {
+      url = "http://download.gna.org/pychart/PyChart-1.39.tar.gz";
+      sha256 = "882650928776a7ca72e67054a9e0ac98f78645f279c0cfb5910db28f03f07c2e";
+    };
+
+    meta = with stdenv.lib; {
+      description = "Library for creating high quality encapsulated Postscript, PDF, PNG, or SVG charts";
+      homepage = http://home.gna.org/pychart/;
+      license = licenses.gpl2;
+    };
+  };
+
 }); in pythonPackages
