From: "AmineChikhaoui" <amine@chikhaoui.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlpack: init at 3.2.1
Date: Fri, 15 Nov 2019 19:57:41 +0000
Message-ID: <73469.patch.101d0b827ad7@nixpkgs.nixlore.dev>
In-Reply-To: <73469@nixpkgs.nixlore.dev>
References: <73469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73469/commits/101d0b827ad7a0f23c50c6e57fda24d8995f92dc
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* ensmallen: init at 2.10.3
---
 .../libraries/ensmallen/default.nix           | 30 +++++++++++++++++++
 pkgs/development/libraries/mlpack/default.nix | 29 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 14 +++++++++
 3 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/libraries/ensmallen/default.nix
 create mode 100644 pkgs/development/libraries/mlpack/default.nix

diff --git a/pkgs/development/libraries/ensmallen/default.nix b/pkgs/development/libraries/ensmallen/default.nix
new file mode 100644
index 000000000000..e7bedec87e9c
--- /dev/null
+++ b/pkgs/development/libraries/ensmallen/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, lib, armadillo, cmake, fetchFromGitHub, openmp ? null, enableOpenMP ? false }:
+assert enableOpenMP -> openmp != null;
+
+stdenv.mkDerivation rec {
+  pname = "ensmallen";
+  version = "2.10.3";
+
+  src = fetchFromGitHub {
+    owner = "mlpack";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-pLpBPnFfkqd6M1wbmuxxTb+/XwE1PtcZyLgm7ozwDVk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ armadillo ] ++ (lib.optional enableOpenMP openmp);
+
+  cmakeFlags = [ "-DUSE_OPENMP=${if enableOpenMP then "ON" else "OFF"}" ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A header-only C++ library for mathematical optimization";
+    homepage = "https://ensmallen.org/";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ aminechikhaoui ];
+  };
+}
diff --git a/pkgs/development/libraries/mlpack/default.nix b/pkgs/development/libraries/mlpack/default.nix
new file mode 100644
index 000000000000..ae6692f36f79
--- /dev/null
+++ b/pkgs/development/libraries/mlpack/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, lib, armadillo, boost, cmake, fetchFromGitHub, ensmallen
+, enableOpenMP ? false }:
+
+stdenv.mkDerivation rec {
+  pname = "mlpack";
+  version = "3.2.1";
+
+  src = fetchFromGitHub {
+    owner = "mlpack";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-/UN/Pmt7m3s9pq4I3XTt0AbHEj3nbbdWeLLcs1TE+9w=";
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
+    maintainers = with maintainers; [ aminechikhaoui ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79b78ab3ad8b..a7ebc825d997 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -857,6 +857,13 @@ in
 
   enpass = callPackage ../tools/security/enpass { };
 
+  ensmallen = callPackage ../development/libraries/ensmallen { };
+
+  ensmallenOpenMP = callPackage ../development/libraries/ensmallen {
+    openmp = llvmPackages.openmp;
+    enableOpenMP = true;
+  };
+
   essentia-extractor = callPackage ../tools/audio/essentia-extractor { };
 
   esh = callPackage ../tools/text/esh { };
@@ -1904,6 +1911,13 @@ in
 
   mlarchive2maildir = callPackage ../applications/networking/mailreaders/mlarchive2maildir { };
 
+  mlpack = callPackage ../development/libraries/mlpack {};
+
+  mlpackOpenMP = callPackage ../development/libraries/mlpack {
+    ensmallen = ensmallenOpenMP;
+    enableOpenMP = true;
+  };
+
   monetdb = callPackage ../servers/sql/monetdb { };
 
   mousetweaks = callPackage ../applications/accessibility/mousetweaks {
