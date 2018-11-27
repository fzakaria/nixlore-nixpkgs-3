From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.minc2_simple: init at 2018-12-20
Date: Tue, 27 Nov 2018 05:16:11 +0000
Message-ID: <51094.patch.00f8ffbf0f80@nixpkgs.nixlore.dev>
In-Reply-To: <51094@nixpkgs.nixlore.dev>
References: <51094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51094/commits/00f8ffbf0f80440e12bd225ef35594e7cadf1649
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/minc2-simple/default.nix   | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/minc2-simple/default.nix

diff --git a/pkgs/development/python-modules/minc2-simple/default.nix b/pkgs/development/python-modules/minc2-simple/default.nix
new file mode 100644
index 000000000000..58100f2d2446
--- /dev/null
+++ b/pkgs/development/python-modules/minc2-simple/default.nix
@@ -0,0 +1,28 @@
+{ buildPythonPackage, fetchFromGitHub, stdenv, cmake,
+  hdf5, libminc, minc2_simple, minc_tools, mni_autoreg,
+  cffi, six, numpy, scipy, pytest }:
+
+buildPythonPackage rec {
+  name     = "minc2-simple-${version}";
+  version  = "2018-12-20";
+
+  src = fetchFromGitHub {
+    owner  = "vfonov";
+    repo   = "minc2-simple";
+    rev    = "e04414eb74052d8a6f9fb4bedda7f0894e86ac82";
+    sha256 = "1miy942ibbcikg0k45d7342ags2gpr29rvhvspwxqgv2jnpcwg05";
+  };
+
+  checkInputs = [ pytest minc_tools mni_autoreg ];
+  buildInputs = [ cffi six numpy scipy hdf5 libminc minc2_simple ];
+
+  preConfigure = "cd python";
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
index c2626721b8e3..ace8acae14b9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1053,6 +1053,10 @@ in {
 
   pyechonest = callPackage ../development/python-modules/pyechonest { };
 
+  minc2_simple = callPackage ../development/python-modules/minc2-simple {
+    inherit (pkgs) minc2_simple;
+  };
+
   pyezminc = callPackage ../development/python-modules/pyezminc { };
 
   billiard = callPackage ../development/python-modules/billiard { };
