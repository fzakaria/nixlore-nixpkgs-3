From: "Moritz Schaefer" <mail@moritzs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] pyBigWig: 0.3.17
Date: Sun, 10 May 2020 21:51:02 +0000
Message-ID: <87551.patch.8efe212fee65@nixpkgs.nixlore.dev>
In-Reply-To: <87551@nixpkgs.nixlore.dev>
References: <87551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87551/commits/8efe212fee65f05dccb7bfaba8b2401bd1a1ff4f
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyBigWig/default.nix       | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyBigWig/default.nix

diff --git a/pkgs/development/python-modules/pyBigWig/default.nix b/pkgs/development/python-modules/pyBigWig/default.nix
new file mode 100644
index 000000000000..0ddf9ad6c0c8
--- /dev/null
+++ b/pkgs/development/python-modules/pyBigWig/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi, numpy, pytest, zlib }:
+buildPythonPackage rec {
+  version = "0.3.17";
+  pname = "pyBigWig";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "41f64f802689ed72e15296a21a4b7abd3904780b2e4f8146fd29098fc836fd94";
+  };
+
+  checkInputs = [ pytest ];
+  propagatedBuildInputs = [ numpy zlib ];
+
+  checkPhase = ''
+    pytest
+  '';
+
+  # Tests require extra dependencies
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/deeptools/pyBigWig";
+    description = "A python extension for quick access to bigWig and bigBed files";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3eeb5b8688d7..04496e8c905e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7362,6 +7362,8 @@ in {
   scikit-plot = callPackage ../development/python-modules/scikit-plot { };
 
   pybedtools = callPackage ../development/python-modules/pybedtools { };
+
+  pyBigWig = callPackage ../development/python-modules/pyBigWig { };
 });
 
 in fix' (extends overrides packages)
