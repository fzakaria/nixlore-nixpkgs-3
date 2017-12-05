From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r2-cutter: init at 1.0(.0), radare2 qt gui
Date: Tue, 05 Dec 2017 14:10:55 +0000
Message-ID: <32345.patch.56a05d96db41@nixpkgs.nixlore.dev>
In-Reply-To: <32345@nixpkgs.nixlore.dev>
References: <32345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32345/commits/56a05d96db410444d679e71f22df58d7ffe844a2
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naming "r2-cutter" since "cutter" already exists,
but AFAIK this naming is not used anywhere else currently.
---
 .../tools/analysis/cutter/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/cutter/default.nix

diff --git a/pkgs/development/tools/analysis/cutter/default.nix b/pkgs/development/tools/analysis/cutter/default.nix
new file mode 100644
index 000000000000..b6f6efa63464
--- /dev/null
+++ b/pkgs/development/tools/analysis/cutter/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, qmake, pkgconfig, qtbase, qtsvg, radare2 }:
+
+
+stdenv.mkDerivation rec {
+  name = "r2-cutter-${version}";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "radareorg";
+    repo = "cutter";
+    rev = "b331dfd083edbbcbd33de83ce7bba17f4d142fe6";
+    sha256 = "0y53fxzxszy785xc7glrqnybnar3560kc3q0ih6nzz4bb7i0ghx1";
+  };
+
+  postUnpack = "export sourceRoot=$sourceRoot/src";
+
+  prePatch = ''
+    substituteInPlace cutter.pro \
+      --replace cutter-small.png cutter_appicon.svg
+    substituteInPlace cutter.desktop \
+      --replace Icon=cutter Icon=cutter_appicon
+  '';
+
+  nativeBuildInputs = [ qmake pkgconfig ];
+  buildInputs = [ qtbase qtsvg radare2 ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "A Qt and C++ GUI for radare2 reverse engineering framework";
+    homepage = src.meta.homepage;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dtzWill ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 945a03484d34..0b92339e1368 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7578,6 +7578,7 @@ with pkgs;
     rubyBindings = config.radare.rubyBindings or false;
     luaBindings = config.radare.luaBindings or false;
   };
+  r2-cutter = qt5.callPackage ../development/tools/analysis/cutter { };
 
   ragel = ragelStable;
 
