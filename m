From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Add gffutils python package
Date: Sun, 10 May 2020 21:50:57 +0000
Message-ID: <87551.patch.3f0da83da680@nixpkgs.nixlore.dev>
In-Reply-To: <87551@nixpkgs.nixlore.dev>
References: <87551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87551/commits/3f0da83da680eba2532e47814eb733ebd19ee53e
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gffutils/default.nix       | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/gffutils/default.nix

diff --git a/pkgs/development/python-modules/gffutils/default.nix b/pkgs/development/python-modules/gffutils/default.nix
new file mode 100644
index 000000000000..cced12f2425c
--- /dev/null
+++ b/pkgs/development/python-modules/gffutils/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi
+, pyfaidx, six, argh, argcomplete, simplejson }:
+buildPythonPackage rec {
+  version = "0.10.1";
+  pname = "gffutils";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a8fc39006d7aa353147238160640e2210b168f7849cb99896be3fc9441e351cb";
+  };
+
+  checkInputs = [ ];
+  propagatedBuildInputs = [ pyfaidx six argh argcomplete simplejson ];
+
+  checkPhase = ''
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/daler/gffutils";
+    description = "GFF and GTF file manipulation and interconversion http://daler.github.io/gffutils";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 66511f80723f..887336658dce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7356,6 +7356,8 @@ in {
   tinytimer = callPackage ../development/python-modules/tinytimer { };
 
   pyensembl = callPackage ../development/python-modules/pyensembl { };
+
+  gffutils = callPackage ../development/python-modules/gffutils { };
 });
 
 in fix' (extends overrides packages)
