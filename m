From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wxPython: 3.0.0.0 -> 3.0.2.0
Date: Sat, 05 Sep 2015 09:19:39 +0000
Message-ID: <9665.patch.eb42c82f6b27@nixpkgs.nixlore.dev>
In-Reply-To: <9665@nixpkgs.nixlore.dev>
References: <9665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9665/commits/eb42c82f6b27fa9b5545479a58f7a1d597dff244
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wxPython/3.0.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
index 4974daebb2bb..2ef62b87cc5a 100644
--- a/pkgs/development/python-modules/wxPython/3.0.nix
+++ b/pkgs/development/python-modules/wxPython/3.0.nix
@@ -4,7 +4,7 @@ assert wxGTK.unicode;
 
 with stdenv.lib;
 
-let version = "3.0.0.0"; in
+let version = "3.0.2.0"; in
 
 if isPyPy then throw "wxPython-${version} not supported for interpreter ${python.executable}" else stdenv.mkDerivation {
   name = "wxPython-${version}";
@@ -13,7 +13,7 @@ if isPyPy then throw "wxPython-${version} not supported for interpreter ${python
   
   src = fetchurl {
     url = "mirror://sourceforge/wxpython/wxPython-src-${version}.tar.bz2";
-    sha256 = "af88695e820dd914e8375dc91ecb736f6fb605979bb38460ace61bbea494dc11";
+    sha256 = "0qfzx3sqx4mwxv99sfybhsij4b5pc03ricl73h4vhkzazgjjjhfm";
   };
   
   buildInputs = [ pkgconfig wxGTK (wxGTK.gtk) pythonPackages.python pythonPackages.wrapPython ]
@@ -26,4 +26,4 @@ if isPyPy then throw "wxPython-${version} not supported for interpreter ${python
   meta = {
     platforms = stdenv.lib.platforms.all;
   };
-}
\ No newline at end of file
+}
