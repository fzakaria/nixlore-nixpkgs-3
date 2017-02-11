From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] agate: 1.2.2 -> 1.5.5
Date: Sat, 11 Feb 2017 23:49:36 +0000
Message-ID: <22689.patch.50f7e3091eff@nixpkgs.nixlore.dev>
In-Reply-To: <22689@nixpkgs.nixlore.dev>
References: <22689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22689/commits/50f7e3091eff4ba8d3589953beda2bf72a70cdfb
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6d9ad4d64b3..761a5922b62f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -98,8 +98,7 @@ in {
   aenum = callPackage ../development/python-modules/aenum { };
 
   agate = buildPythonPackage rec {
-    name = "agate-1.2.2";
-    disabled = isPy3k;
+    name = "agate-1.5.5";
 
     meta = {
       description = "A Python data analysis library that is optimized for humans instead of machines";
@@ -108,11 +107,13 @@ in {
       maintainers = with maintainers; [ vrthra ];
     };
 
-    propagatedBuildInputs = with self; [ discid six parsedatetime isodate Babel pytimeparse ];
+    doCheck = false;
+
+    propagatedBuildInputs = with self; [ discid six parsedatetime isodate Babel pytimeparse awesome-slugify leather];
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/a/agate/${name}.tar.gz";
-      sha256 = "0h2w30a0zhylivz86d823a05hvg8w8p61lmm855z1wwkgml9l9d4";
+      sha256 = "0rajv5zpnfkr5yr5bgr26rjs8yz6vj6mm57h4li2li2ayigdlq98";
     };
   };
 
