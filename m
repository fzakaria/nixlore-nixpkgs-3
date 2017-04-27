From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] New python package: httpserver
Date: Thu, 27 Apr 2017 08:10:19 +0000
Message-ID: <25256.patch.d8668d7ce22f@nixpkgs.nixlore.dev>
In-Reply-To: <25256@nixpkgs.nixlore.dev>
References: <25256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25256/commits/d8668d7ce22f4a1cd3312999f30c78cc0e2ef338
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3e0b3feaa9b..aaa92a54df7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2962,6 +2962,33 @@ in {
     };
   };
 
+  httpserver = buildPythonPackage rec {
+    name = "${pname}-${version}";
+    pname = "httpserver";
+    version = "1.1.0";
+    buildInputs = with self; [ docopt ];
+    doCheck = false;
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
+      sha256 = "1q62g324dvb0hqdwwrnj41sqr4d3ly78v9nc26rz1whj4pwdmhsv";
+    };
+    meta = {
+      description = "Python 3.4 asyncio implementation of an HTTP server";
+      longDescription = ''
+        - Supports HTTP/1.1
+        - Supports Keep-Alive
+        - Serve a specific hostname only
+        - Bind to an ip address
+        - Uses asyncio
+        - Installs an 'httpserver' command
+      '';
+      homepage = https://github.com/mozilla/bleach;
+      downloadPage = https://github.com/mozilla/bleach/releases;
+      license = licenses.asl20;
+      maintainers = with maintainers; [ prikhi ];
+    };
+  };
+
   bleach = buildPythonPackage rec {
     pname = "bleach";
     version = "2.0.0";
@@ -22339,7 +22366,7 @@ in {
     };
 
     buildInputs = with self; [ nose ] ++ optionals isPy27 [mock];
-    propagatedBuildInputs = with self; [traitlets jupyter_core jupyter_client pygments ipykernel pyqt4];
+    propagatedBuildInputs = with self; [traitlets jupyter_core jupyter_client pygments ipykernel pyqt5];
 
     # : cannot connect to X server
     doCheck = false;
