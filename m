From: "wisut hantanong" <wizzup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] pythonPackages.tempora : move to separate expression
Date: Thu, 31 Aug 2017 14:33:55 +0000
Message-ID: <28793.patch.43acfe0f49f9@nixpkgs.nixlore.dev>
In-Reply-To: <28793@nixpkgs.nixlore.dev>
References: <28793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28793/commits/43acfe0f49f9905a5b4d2ed725d00b1c97763ceb
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tempora/default.nix        | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +---
 2 files changed, 20 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/tempora/default.nix

diff --git a/pkgs/development/python-modules/tempora/default.nix b/pkgs/development/python-modules/tempora/default.nix
new file mode 100644
index 000000000000..69006a319055
--- /dev/null
+++ b/pkgs/development/python-modules/tempora/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, setuptools_scm, six }:
+
+buildPythonPackage rec {
+  version = "1.4";
+  pname = "tempora";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ysvns22i5hzhl5ln4n86bq10j8xwvd09z8qw1zjr3s0fj3lynza";
+  };
+
+  doCheck = false;
+
+  buildInputs = [ setuptools_scm ];
+
+  propagatedBuildInputs = [ six ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b93049bca17e..82362e754605 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -28183,9 +28183,7 @@ EOF
     propagatedBuildInputs = with self; [ websocket_client requests ];
   };
 
-  tempora = buildPythonPackage rec {
-    name = "tempora-${version}";
-    version = "1.4";
+  tempora= callPackage ../development/python-modules/tempora { };
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/t/tempora/${name}.tar.gz";
