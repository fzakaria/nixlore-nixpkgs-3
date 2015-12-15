From: "Edward Tate" <cmalune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added zint barcode generation library
Date: Tue, 15 Dec 2015 20:44:23 +0000
Message-ID: <11752.patch.f9140e6bc275@nixpkgs.nixlore.dev>
In-Reply-To: <11752@nixpkgs.nixlore.dev>
References: <11752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11752/commits/f9140e6bc275ca754a4c0486beba0d19b900032c
X-GitHub-Login: et4te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zint/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/misc/zint/default.nix

diff --git a/pkgs/applications/misc/zint/default.nix b/pkgs/applications/misc/zint/default.nix
new file mode 100644
index 000000000000..927ee9d33a45
--- /dev/null
+++ b/pkgs/applications/misc/zint/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, libpng, zlib, cmake, qt4 }:
+
+let
+  version = "2.4.2";
+in
+stdenv.mkDerivation {
+  name = "zint-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/et4te/zint/";
+    sha256 = "1ki5148iblnma8kf64pn4h6llz2fgqw44zfg99xhpic06j77ip03";
+  };
+
+  buildInputs = [ cmake stdenv libpng zlib qt4 ];
+
+  configurePhase = ''
+    cmake -DCMAKE_INSTALL_PREFIX=$out
+  '';
+
+  meta = {
+    homepage = "https://zint.github.io";
+    description = "A barcode generator library written in C.";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dfcb62d750c0..bab836b00037 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3637,6 +3637,8 @@ let
   zile = callPackage ../applications/editors/zile { };
 
   zinnia = callPackage ../tools/inputmethods/zinnia { };
+  zint = callPackage ../applications/misc/zint { };
+  
   tegaki-zinnia-japanese = callPackage ../tools/inputmethods/tegaki-zinnia-japanese { };
 
   zimreader = callPackage ../tools/text/zimreader { };
