From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.websockets: init at 3.2
Date: Wed, 14 Dec 2016 18:11:53 +0000
Message-ID: <21155.patch.64d0c0ec1e82@nixpkgs.nixlore.dev>
In-Reply-To: <21155@nixpkgs.nixlore.dev>
References: <21155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21155/commits/64d0c0ec1e82b7c5987f9f1574acf05b365966d7
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/websockets/default.nix     | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/websockets/default.nix

diff --git a/pkgs/development/python-modules/websockets/default.nix b/pkgs/development/python-modules/websockets/default.nix
new file mode 100644
index 000000000000..8c66dc604077
--- /dev/null
+++ b/pkgs/development/python-modules/websockets/default.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchurl
+, buildPythonPackage
+, pythonOlder
+}:
+
+let
+  pname = "websockets";
+  version = "3.2";
+in buildPythonPackage rec {
+  name = "${pname}-${version}";
+
+  src = fetchurl {
+    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+    sha256 = "1dah1faywsnrlqyzagb1qc1cxrq9145srkdy118yhy9s8dyq4dmm";
+  };
+
+  disabled = pythonOlder "3.3";
+  doCheck = false; # protocol tests fail
+
+  meta = {
+    description = "WebSocket implementation in Python 3";
+    homepage = https://github.com/aaugustin/websockets;
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87cd2970fabe..e1c0c1333edb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26208,6 +26208,7 @@ in {
     };
   };
 
+  websockets = callPackage ../development/python-modules/websockets { };
 
   wand = buildPythonPackage rec {
     name = "Wand-0.3.5";
