From: "Gabriel Adomnicai" <gabesoft@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bcolz init at 1.1.2
Date: Thu, 21 Sep 2017 03:35:19 +0000
Message-ID: <29627.patch.ebb565600161@nixpkgs.nixlore.dev>
In-Reply-To: <29627@nixpkgs.nixlore.dev>
References: <29627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29627/commits/ebb5656001610afc15e2b6a639fa469c711de1ee
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bcolz/default.nix          | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/bcolz/default.nix

diff --git a/pkgs/development/python-modules/bcolz/default.nix b/pkgs/development/python-modules/bcolz/default.nix
new file mode 100644
index 000000000000..b0e0ebb8efef
--- /dev/null
+++ b/pkgs/development/python-modules/bcolz/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, numpy, mock, setuptools_scm, cython, isPy3k }:
+
+buildPythonPackage rec {
+  pname = "bcolz";
+  version = "1.1.2";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0ws0b9p1r4gcxic7fm8clm2q2ily3bd6i4giczw4s6gv5ilk7ds2";
+  };
+
+  doCheck = !isPy3k;
+
+  buildInputs = [ setuptools_scm cython ];
+  propagatedBuildInputs = [ numpy mock ];
+
+  meta = with stdenv.lib; {
+    description = "A columnar data container that can be compressed";
+    homepage = "https://github.com/Blosc/bcolz";
+    maintainers = with maintainers; [ gabesoft ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f519e182d3ea..af1b1ac52ad4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3677,6 +3677,7 @@ in {
     };
   };
 
+  bcolz = callPackage ../development/python-modules/bcolz { };
 
   pbkdf2 = buildPythonPackage rec {
     name = "pbkdf2-1.3";
