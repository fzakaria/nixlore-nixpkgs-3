From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.peakutils: init at 1.3.2
Date: Wed, 11 Dec 2019 06:55:54 +0000
Message-ID: <75482.patch.7ad9d5e9ddf0@nixpkgs.nixlore.dev>
In-Reply-To: <75482@nixpkgs.nixlore.dev>
References: <75482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75482/commits/7ad9d5e9ddf0aac694e7a5ce76a4ac8845623fb4
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peakutils/default.nix      | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/peakutils/default.nix

diff --git a/pkgs/development/python-modules/peakutils/default.nix b/pkgs/development/python-modules/peakutils/default.nix
new file mode 100644
index 000000000000..8075b164e7f6
--- /dev/null
+++ b/pkgs/development/python-modules/peakutils/default.nix
@@ -0,0 +1,32 @@
+{ lib, buildPythonPackage, fetchPypi
+, numpy
+, scipy
+, pandas
+}:
+
+buildPythonPackage rec {
+  pname = "peakutils";
+  version = "1.3.2";
+
+  src = fetchPypi {
+    pname = "PeakUtils";
+    inherit version;
+    sha256 = "2cf1f609132f0219e2fc9c7e221b62d1c82c9a502ec9a4c1195823423275c954";
+  };
+
+    propagatedBuildInputs = [
+      numpy
+      scipy
+      pandas
+    ];
+
+  # https://bitbucket.org/lucashnegri/peakutils/issues/36/exp-not-found
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Peak detection utilities for 1D data";
+    homepage = https://bitbucket.org/lucashnegri/peakutils;
+    license = licenses.mit;
+    maintainers = [ maintainers.tbenst ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21f0ee5f230e..c0c097b28a76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -898,6 +898,8 @@ in {
 
   pdfx = callPackage ../development/python-modules/pdfx { };
 
+  peakutils = callPackage ../development/python-modules/peakutils { };
+
   pynwb = callPackage ../development/python-modules/pynwb { };
 
   pyperf = callPackage ../development/python-modules/pyperf { };
