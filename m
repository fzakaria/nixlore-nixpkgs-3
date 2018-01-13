From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zxcvbn-c: name after the project not the library
Date: Sat, 13 Jan 2018 04:14:42 +0000
Message-ID: <33822.patch.27d5ad95396f@nixpkgs.nixlore.dev>
In-Reply-To: <33822@nixpkgs.nixlore.dev>
References: <33822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33822/commits/27d5ad95396f4189a3273c7b12526101e450449c
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libzxcvbn/default.nix           | 24 -------------------
 .../libraries/zxcvbn-c/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++--
 3 files changed, 26 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/development/libraries/libzxcvbn/default.nix
 create mode 100644 pkgs/development/libraries/zxcvbn-c/default.nix

diff --git a/pkgs/development/libraries/libzxcvbn/default.nix b/pkgs/development/libraries/libzxcvbn/default.nix
deleted file mode 100644
index 7f17c504849a..000000000000
--- a/pkgs/development/libraries/libzxcvbn/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ stdenv, fetchgit }:
-stdenv.mkDerivation rec {
-  name = "libzxcvbn0_${version}";
-  version = "2.3";
-
-  src = fetchgit {
-    url = "https://github.com/tsyrogit/zxcvbn-c";
-    rev = "50b74db43bc3467b3fbf28b10606e955b40566ed";
-    sha256 = "1m097b4qq1r3kk4b236pc3mpaj22il9fh43ifagad5wy54x8zf7b";
-  };
-
-  installPhase = ''
-    mkdir -p $out/lib
-    cp -R libzxcvbn.so* $out/lib/
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/tsyrogit/zxcvbn-c;
-    description = "A C/C++ implementation of the zxcvbn password strength estimation";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ xurei ];
-  };
-}
diff --git a/pkgs/development/libraries/zxcvbn-c/default.nix b/pkgs/development/libraries/zxcvbn-c/default.nix
new file mode 100644
index 000000000000..1ba073943483
--- /dev/null
+++ b/pkgs/development/libraries/zxcvbn-c/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  name = "zxcvbn-c-${version}";
+  version = "2.3";
+
+  src = fetchFromGitHub {
+    owner = "tsyrogit";
+    repo = "zxcvbn-c";
+    rev = "v${version}";
+    sha256 = "1m097b4qq1r3kk4b236pc3mpaj22il9fh43ifagad5wy54x8zf7b";
+  };
+
+  installPhase = ''
+    install -D -t $out/lib libzxcvbn.so*
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/tsyrogit/zxcvbn-c;
+    description = "A C/C++ implementation of the zxcvbn password strength estimation";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ xurei ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 369ec8774af2..080dcee11be8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10047,8 +10047,6 @@ with pkgs;
 
   libzdb = callPackage ../development/libraries/libzdb { };
 
-  libzxcvbn = callPackage ../development/libraries/libzxcvbn { };
-
   libwacom = callPackage ../development/libraries/libwacom { };
 
   lightning = callPackage ../development/libraries/lightning { };
@@ -20128,6 +20126,8 @@ with pkgs;
 
   zsnes = callPackage_i686 ../misc/emulators/zsnes { };
 
+  zxcvbn-c = callPackage ../development/libraries/zxcvbn-c { };
+
   snes9x-gtk = callPackage ../misc/emulators/snes9x-gtk { };
 
   openmsx = callPackage ../misc/emulators/openmsx {
