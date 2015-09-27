From: "Greyson Fischer" <greyson@foosoft.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.ofxclient: init at 1.3.8
Date: Sun, 27 Sep 2015 02:38:49 +0000
Message-ID: <10083.patch.3cf410680680@nixpkgs.nixlore.dev>
In-Reply-To: <10083@nixpkgs.nixlore.dev>
References: <10083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10083/commits/3cf4106806807f3dedfe1cdd671d96de78a085b5
X-GitHub-Login: greyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c4acc56d5e4..fc21f7b9b901 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17960,6 +17960,19 @@ let
     };
   };
 
+  ofxclient = buildPythonPackage rec {
+    name = "ofxclient-1.3.8";
+	src = pkgs.fetchurl {
+	  url = "https://pypi.python.org/packages/source/o/ofxclient/${name}.tar.gz";
+	  md5 = "a632e157f9c98524bf9302a0c6788174";
+	};
+
+	# ImportError: No module named tests
+	doCheck = false;
+
+	propagatedBuildInputs = with self; [ ofxhome ofxparse beautifulsoup keyring argparse ];
+  };
+
   ofxhome = buildPythonPackage rec {
 	name = "ofxhome-0.3.1";
 	src = pkgs.fetchurl {
