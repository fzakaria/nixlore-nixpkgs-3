From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numpy: add version 1.9
Date: Mon, 25 Apr 2016 16:06:35 +0000
Message-ID: <14976.patch.a6c4bda78b99@nixpkgs.nixlore.dev>
In-Reply-To: <14976@nixpkgs.nixlore.dev>
References: <14976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14976/commits/a6c4bda78b998ac205b1ad2d0ef37ebe55b7e996
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                       | 1 +
 pkgs/development/python-modules/numpy.nix | 2 +-
 pkgs/top-level/python-packages.nix        | 8 ++++++++
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 6dad71ad5644..5e3080e9b0e6 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -12,6 +12,7 @@
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
   aboseley = "Adam Boseley <adam.boseley@gmail.com>";
   adev = "Adrien Devresse <adev@adev.name>";
+  adnelson = "Allen Nelson <anelson@narrativescience.com>";
   Adjective-Object = "Maxwell Huang-Hobbs <mhuan13@gmail.com>";
   aespinosa = "Allan Espinosa <allan.espinosa@outlook.com>";
   aflatter = "Alexander Flatter <flatter@fastmail.fm>";
diff --git a/pkgs/development/python-modules/numpy.nix b/pkgs/development/python-modules/numpy.nix
index 0276d9ede3dd..cf2fc797049c 100644
--- a/pkgs/development/python-modules/numpy.nix
+++ b/pkgs/development/python-modules/numpy.nix
@@ -46,6 +46,6 @@ in buildPythonPackage (args // rec {
   meta = {
     description = "Scientific tools for Python";
     homepage = "http://numpy.scipy.org/";
-    maintainers = with lib.maintainers; [ fridh ];
+    maintainers = with lib.maintainers; [ fridh adnelson ];
   } // (args.meta or {});
 })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23aa0c8d3ce1..1fad884aadc1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13338,6 +13338,14 @@ in modules // {
 
   numpy = self.numpy_1_11;
 
+  numpy_1_9 = self.buildNumpyPackage rec {
+    version = "1.9.2";
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/n/numpy/numpy-${version}.tar.gz";
+      sha256 = "0apgmsk9jlaphb2dp1zaxqzdxkf69h1y3iw2d1pcnkj31cmmypij";
+    };
+  };
+
   numpy_1_10 = self.buildNumpyPackage rec {
     version = "1.10.4";
     src = pkgs.fetchurl {
