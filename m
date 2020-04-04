From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libturbojpeg: init at 2.0.4
Date: Sat, 04 Apr 2020 19:34:43 +0000
Message-ID: <84269.patch.e7400c6b26ff@nixpkgs.nixlore.dev>
In-Reply-To: <84269@nixpkgs.nixlore.dev>
References: <84269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84269/commits/e7400c6b26ff9f92f56ee99f4ca1c14c7ddbd95f
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libturbojpeg/default.nix        | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/libturbojpeg/default.nix

diff --git a/pkgs/development/libraries/libturbojpeg/default.nix b/pkgs/development/libraries/libturbojpeg/default.nix
new file mode 100644
index 000000000000..649006c16d25
--- /dev/null
+++ b/pkgs/development/libraries/libturbojpeg/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, cmake, nasm }:
+
+stdenv.mkDerivation rec {
+  pname = "libturbojpeg";
+  version = "2.0.4";
+
+  src = fetchFromGitHub {
+    owner = "libjpeg-turbo";
+    repo = "libjpeg-turbo";
+    rev = version;
+    sha256 = "0p19xhsydl582swlvj6lsiql7x7kqjn03m2ryrzivr0pxqkzaaf9";
+  };
+
+  nativeBuildInputs = [ cmake nasm ];
+
+  meta = with stdenv.lib; {
+    description = "libjpeg-turbo is a JPEG image codec that uses SIMD instructions (MMX, SSE2, AVX2, NEON, AltiVec) to accelerate baseline JPEG compression and decompression on x86, x86-64, ARM, and PowerPC systems, as well as progressive JPEG compression on x86 and x86-64 systems.";
+    inherit (src.meta) homepage;
+    license     = [ licenses.ijg licenses.bsd3 licenses.zlib ];
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ colemickens ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d8db3697f27..ec9e871ed7eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4886,6 +4886,8 @@ in
 
   libtins = callPackage ../development/libraries/libtins { };
 
+  libturbojpeg = callPackage ../development/libraries/libturbojpeg { };
+
   libshout = callPackage ../development/libraries/libshout { };
 
   libqb = callPackage ../development/libraries/libqb { };
