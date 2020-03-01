From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ensmallen: init at 2.11.3
Date: Sun, 01 Mar 2020 19:03:09 +0000
Message-ID: <81456.patch.69a9e81bd92d@nixpkgs.nixlore.dev>
In-Reply-To: <81456@nixpkgs.nixlore.dev>
References: <81456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81456/commits/69a9e81bd92d8874fedb261737c48cdc8e534c93
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/ensmallen/default.nix           | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/ensmallen/default.nix

diff --git a/pkgs/development/libraries/ensmallen/default.nix b/pkgs/development/libraries/ensmallen/default.nix
new file mode 100644
index 000000000000..911b30aec386
--- /dev/null
+++ b/pkgs/development/libraries/ensmallen/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, lib, fetchFromGitHub
+, cmake, armadillo, openmp
+, enableOpenMP ? true }:
+
+stdenv.mkDerivation rec {
+  pname = "ensmallen";
+  version = "2.11.3";
+
+  src = fetchFromGitHub {
+    owner = "mlpack";
+    repo = pname;
+    rev = version;
+    sha256 = "1z9zflj0k6vams48ar193j3yyz7jzdfv5s9kra81himfz91f6ak3";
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
+    maintainers = with maintainers; [ eadwu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7bfb8a7acfa..d09a2e9499a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -893,6 +893,10 @@ in
 
   enpass = callPackage ../tools/security/enpass { };
 
+  ensmallen = callPackage ../development/libraries/ensmallen {
+    openmp = llvmPackages.openmp;
+  };
+
   essentia-extractor = callPackage ../tools/audio/essentia-extractor { };
 
   esh = callPackage ../tools/text/esh { };
