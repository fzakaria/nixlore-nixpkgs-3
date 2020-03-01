From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mlpack: init at 3.2.2
Date: Sun, 01 Mar 2020 19:03:10 +0000
Message-ID: <81456.patch.d15e7d946757@nixpkgs.nixlore.dev>
In-Reply-To: <81456@nixpkgs.nixlore.dev>
References: <81456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81456/commits/d15e7d946757bf13d85f2a5460f87635080cef90
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mlpack/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++-
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/libraries/mlpack/default.nix

diff --git a/pkgs/development/libraries/mlpack/default.nix b/pkgs/development/libraries/mlpack/default.nix
new file mode 100644
index 000000000000..8d72df478fc8
--- /dev/null
+++ b/pkgs/development/libraries/mlpack/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, fetchFromGitHub
+, cmake, armadillo, boost, ensmallen
+, enableOpenMP ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "mlpack";
+  version = "3.2.2";
+
+  src = fetchFromGitHub {
+    owner = "mlpack";
+    repo = pname;
+    rev = version;
+    sha256 = "0cazsm4gh23lsgdhq94cr8m27jnvdfyxavdvb26wzs1f859xqvhz";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ armadillo boost ensmallen ];
+
+  cmakeFlags = [ "-DUSE_OPENMP=${if enableOpenMP then "ON" else "OFF"}" ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A scalable C++ machine learning library";
+    homepage = "https://www.mlpack.org/";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d09a2e9499a7..a1db8886adbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1996,6 +1996,8 @@ in
 
   mlarchive2maildir = callPackage ../applications/networking/mailreaders/mlarchive2maildir { };
 
+  mlpack = callPackage ../development/libraries/mlpack {};
+
   monetdb = callPackage ../servers/sql/monetdb { };
 
   mons = callPackage ../tools/misc/mons {};
@@ -4068,7 +4070,7 @@ in
   pixd = callPackage ../tools/misc/pixd { };
 
   hey = callPackage ../tools/networking/hey { };
-  
+
   hhpc = callPackage ../tools/misc/hhpc { };
 
   hiera-eyaml = callPackage ../tools/system/hiera-eyaml { };
