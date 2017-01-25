From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python2Packages.legitfs: init at 0.3
Date: Wed, 25 Jan 2017 16:09:47 +0000
Message-ID: <22137.patch.d3f1c7e6893e@nixpkgs.nixlore.dev>
In-Reply-To: <22137@nixpkgs.nixlore.dev>
References: <22137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22137/commits/d3f1c7e6893e7f774a3c1ebeabfff6eb7ae71868
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b94a5d5848b1..f895ec6d53c6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13713,6 +13713,24 @@ in {
     };
   };
 
+  legitfs = buildPythonPackage rec {
+    name = "legitfs-${version}";
+    version = "0.4.0";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/l/legitfs/${name}.tar.gz";
+      sha256 = "02772h17icgnd8sdi4minpwv1wgr2zzy6pns34083z90k78b28im";
+    };
+
+    propagatedBuildInputs = with self; [ dulwich fusepy click Logbook ];
+
+    meta = {
+      homepage = "http://github.com/mbr/legitfs";
+      description = "A read-only FUSE-based filesystem allowing you to browse git repositories";
+      maintainers = with maintainers; [ layus ];
+    };
+  };
+
   lektor = buildPythonPackage rec {
     name = "lektor-${version}";
 
