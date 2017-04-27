From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Moving to pkgs/development/python-modules/httpserver/default.nix
Date: Thu, 27 Apr 2017 08:10:21 +0000
Message-ID: <25256.patch.2ecceca1d123@nixpkgs.nixlore.dev>
In-Reply-To: <25256@nixpkgs.nixlore.dev>
References: <25256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25256/commits/2ecceca1d123e53efa8145c5c4aac5b550ad8776
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/httpserver/default.nix     | 17 ++++++++++++
 pkgs/top-level/python-packages.nix            | 27 +------------------
 2 files changed, 18 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/httpserver/default.nix

diff --git a/pkgs/development/python-modules/httpserver/default.nix b/pkgs/development/python-modules/httpserver/default.nix
new file mode 100644
index 000000000000..e5d7bb688089
--- /dev/null
+++ b/pkgs/development/python-modules/httpserver/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchPypi, buildPythonPackage, docopt }:
+
+buildPythonPackage rec {
+  name = "${pname}-${version}";
+  pname = "httpserver";
+  version = "1.1.0";
+  buildInputs = [ docopt ];
+
+  # Tests pull in lots of other dependencies to emulate different web
+  # drivers.
+  doCheck = false;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1q62g324dvb0hqdwwrnj41sqr4d3ly78v9nc26rz1whj4pwdmhsv";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aaa92a54df7d..5806a44181b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2962,32 +2962,7 @@ in {
     };
   };
 
-  httpserver = buildPythonPackage rec {
-    name = "${pname}-${version}";
-    pname = "httpserver";
-    version = "1.1.0";
-    buildInputs = with self; [ docopt ];
-    doCheck = false;
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
-      sha256 = "1q62g324dvb0hqdwwrnj41sqr4d3ly78v9nc26rz1whj4pwdmhsv";
-    };
-    meta = {
-      description = "Python 3.4 asyncio implementation of an HTTP server";
-      longDescription = ''
-        - Supports HTTP/1.1
-        - Supports Keep-Alive
-        - Serve a specific hostname only
-        - Bind to an ip address
-        - Uses asyncio
-        - Installs an 'httpserver' command
-      '';
-      homepage = https://github.com/mozilla/bleach;
-      downloadPage = https://github.com/mozilla/bleach/releases;
-      license = licenses.asl20;
-      maintainers = with maintainers; [ prikhi ];
-    };
-  };
+  httpserver = callPackage ../development/python-modules/httpserver {};
 
   bleach = buildPythonPackage rec {
     pname = "bleach";
