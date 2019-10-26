From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.minc2_simple: init at minc2_simple.version (unstable-2019-11-12)
Date: Sat, 26 Oct 2019 17:41:17 +0000
Message-ID: <72038.patch.a85f8a00199f@nixpkgs.nixlore.dev>
In-Reply-To: <72038@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038/commits/a85f8a00199f9219afae53815481c7019e1ab4ea
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/minc2-simple/default.nix   | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/minc2-simple/default.nix

diff --git a/pkgs/development/python-modules/minc2-simple/default.nix b/pkgs/development/python-modules/minc2-simple/default.nix
new file mode 100644
index 000000000000..674ff9e6d459
--- /dev/null
+++ b/pkgs/development/python-modules/minc2-simple/default.nix
@@ -0,0 +1,22 @@
+{ buildPythonPackage, fetchFromGitHub, stdenv, cmake,
+  hdf5, libminc, minc2_simple, minc_tools, mni_autoreg,
+  cffi, six, numpy, scipy, pytest }:
+
+buildPythonPackage {
+  pname   = "minc2-simple";
+
+  inherit (minc2_simple) version src;
+
+  sourceRoot = "source/python";
+
+  buildInputs = [ cffi six numpy scipy hdf5 libminc minc2_simple ];
+  checkInputs = [ pytest minc_tools mni_autoreg ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/vfonov/minc2-simple";
+    description = "Simple interface to the libminc medical imaging library";
+    maintainers = with maintainers; [ bcdarwin ];
+    platforms = platforms.linux;
+    license   = licenses.free;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ba179fcad04..3afef2c038a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1705,6 +1705,10 @@ in {
 
   pyepsg = callPackage ../development/python-modules/pyepsg { };
 
+  minc2_simple = callPackage ../development/python-modules/minc2-simple {
+    inherit (pkgs) minc2_simple;
+  };
+
   pyezminc = callPackage ../development/python-modules/pyezminc { };
 
   billiard = callPackage ../development/python-modules/billiard { };
