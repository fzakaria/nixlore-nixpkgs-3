From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] logilab_common: 0.63.2 -> 1.4.1
Date: Sun, 17 Sep 2017 01:16:36 +0000
Message-ID: <29486.patch.dce4276d5eed@nixpkgs.nixlore.dev>
In-Reply-To: <29486@nixpkgs.nixlore.dev>
References: <29486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29486/commits/dce4276d5eedbcfe34deef5a17405b856e9758d5
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logilab/common.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 11 +--------
 2 files changed, 25 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/development/python-modules/logilab/common.nix

diff --git a/pkgs/development/python-modules/logilab/common.nix b/pkgs/development/python-modules/logilab/common.nix
new file mode 100644
index 000000000000..71a383f132e8
--- /dev/null
+++ b/pkgs/development/python-modules/logilab/common.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, unittest2, six }:
+
+buildPythonPackage rec {
+  pname = "logilab-common";
+  version = "1.4.1";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "02in5555iak50gzn35bnnha9s85idmh0wwxaxz13v81z5krn077d";
+  };
+
+  propagatedBuildInputs = [ unittest2 six ];
+
+  # package supports 3.x but tests require egenix-mx-base which is python 2.x only
+  # and is not currently in nixos
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Python packages and modules used by Logilab ";
+    homepage = https://www.logilab.org/project/logilab-common;
+    license = licenses.lgpl;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb277e68b4a6..1bd7c7855b4c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11453,16 +11453,7 @@ in {
     };
   };
 
-  logilab_common = buildPythonPackage rec {
-    name = "logilab-common-0.63.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/l/logilab-common/${name}.tar.gz";
-      sha256 = "1rr81zlmlgdma3s75i5c1l8q2m25v4ac41i9pniik4mhkc6a0fv0";
-    };
-
-    propagatedBuildInputs = with self; [ unittest2 six ];
-  };
+  logilab_common = callPackage ../development/python-modules/logilab/common.nix {};
 
   logilab-constraint = callPackage ../development/python-modules/logilab/constraint.nix {};
 
