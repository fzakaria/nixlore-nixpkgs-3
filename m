From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scikit-image: init at 0.11.3
Date: Sun, 08 Nov 2015 10:37:56 +0000
Message-ID: <10881.patch.8180ffbf7ef0@nixpkgs.nixlore.dev>
In-Reply-To: <10881@nixpkgs.nixlore.dev>
References: <10881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10881/commits/8180ffbf7ef06599c6db0d8768e0d6d744437e35
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42353c8d6bdc..aa4b2af3f6b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15709,6 +15709,26 @@ let
     };
   };
 
+  scikitimage = buildPythonPackage rec {
+    name = "scikit-image-${version}";
+    version = "0.11.3";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/s/scikit-image/${name}.tar.gz";
+      sha256 = "768e568f3299966c294b7eb8cd114fc648f7bfaef422ee9cc750dd8d9d09e44b";
+    };
+
+    buildInputs = with self; [ pkgs.cython nose numpy six ];
+
+    propagatedBuildInputs = with self; [ pillow matplotlib networkx scipy ];
+
+    meta = {
+      description = "Image processing routines for SciPy";
+      homepage = http://scikit-image.org;
+      license = licenses.bsd3;
+    };
+  };
+
 
   scikitlearn = buildPythonPackage rec {
     name = "scikit-learn-${version}";
