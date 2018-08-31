From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtkcore: init at 2.0.9
Date: Fri, 31 Aug 2018 21:36:05 +0000
Message-ID: <45887.patch.41b40632c563@nixpkgs.nixlore.dev>
In-Reply-To: <45887@nixpkgs.nixlore.dev>
References: <45887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45887/commits/41b40632c5638b2ea6e36a34054d3d138571c7ca
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix         |  1 +
 pkgs/desktops/deepin/dtkcore/default.nix | 45 ++++++++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/desktops/deepin/dtkcore/default.nix

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 2070e7bc77f5..2e8669ab09ee 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -9,6 +9,7 @@ let
       inherit (pkgs.gnome3) libgee vte;
       wnck = pkgs.libwnck3;
     };
+    dtkcore = callPackage ./dtkcore { };
 
   };
 
diff --git a/pkgs/desktops/deepin/dtkcore/default.nix b/pkgs/desktops/deepin/dtkcore/default.nix
new file mode 100644
index 000000000000..561e951f34d9
--- /dev/null
+++ b/pkgs/desktops/deepin/dtkcore/default.nix
@@ -0,0 +1,45 @@
+{ stdenv, fetchFromGitHub, pkgconfig, qmake, gsettings-qt, pythonPackages }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "dtkcore";
+  version = "2.0.9";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "0jfl4w3sviy59rl41a5507dbhqhsxy7hqw3gf64a57gjlbdskmm1";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig
+    qmake
+    pythonPackages.wrapPython
+  ];
+
+  buildInputs = [
+    gsettings-qt
+  ];
+
+  postPatch = ''
+    sed -i src/src.pro src/dtk_module.prf \
+      -e "s,\$\''${QT_HOST_DATA}/mkspecs,$out/mkspecs,"
+
+    sed -i tools/script/dtk-translate.py \
+      -e "s,#!env,#!/usr/bin/env,"
+  '';
+
+  postFixup = ''
+    chmod +x $out/lib/dtk2/*.py
+    wrapPythonProgramsIn "$out/lib/dtk2" "$out $pythonPath"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Deepin tool kit core modules";
+    homepage = https://github.com/linuxdeepin/dtkcore;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
