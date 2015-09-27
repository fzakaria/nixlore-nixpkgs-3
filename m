From: "Greyson Fischer" <greyson@foosoft.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.ofxtools: init at 0.3.8
Date: Sun, 27 Sep 2015 02:38:46 +0000
Message-ID: <10083.patch.fce4cc19835d@nixpkgs.nixlore.dev>
In-Reply-To: <10083@nixpkgs.nixlore.dev>
References: <10083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10083/commits/fce4cc19835d23f588722f0bd4bfd3cfe64f8e1f
X-GitHub-Login: greyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5983ff67a3e5..cd5942fddb19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17960,6 +17960,19 @@ let
     };
   };
 
+  ofxtools = buildPythonPackage rec {
+    name = "ofxtools-0.3.8";
+	src = pkgs.fetchurl {
+	  url = "https://pypi.python.org/packages/source/o/ofxtools/${name}.tar.gz";
+	  md5 = "4ac3c3f5223816bc2c48dd818fd434d8";
+	};
+    meta = {
+      homepage = "https://github.com/csingley/ofxtools";
+      description = "Library for working with Open Financial Exchange (OFX) formatted data used by financial institutions";
+      license = licenses.mit;
+    };
+  };
+
   basemap = buildPythonPackage rec {
     name = "basemap-1.0.7";
     disabled = ! isPy27;
