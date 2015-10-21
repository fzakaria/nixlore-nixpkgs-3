From: "Igor Sharonov" <igor.sharonov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.colour: init at 0.1.2
Date: Wed, 21 Oct 2015 16:05:50 +0000
Message-ID: <10516.patch.754b77248479@nixpkgs.nixlore.dev>
In-Reply-To: <10516@nixpkgs.nixlore.dev>
References: <10516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10516/commits/754b772484793f0c0ad1d7ef39577a6075eb3e03
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ea48f7f54ee..275fa749729f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1141,6 +1141,25 @@ let
     propagatedBuildInputs = with self; [ iowait psutil pyzmq tornado mock ];
   };
 
+  colour = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "colour";
+    version = "0.1.2";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/c/${pname}/${name}.tar.gz";
+      sha256 = "0w1j43l76zw10dvs2kk7jz7kqj2ss7gfgfdxyls27pckwin89gxb";
+    };
+
+    buildInputs = with self; [ d2to1 ];
+
+    meta = {
+      description = "Converts and manipulates common color representation (RGB, HSV, web, ...)";
+      homepage = https://github.com/vaab/colour;
+      license = licenses.bsd2;
+    };
+  };
+
   cornice = buildPythonPackage rec {
     name = "cornice-${version}";
     version = "0.17.0";
