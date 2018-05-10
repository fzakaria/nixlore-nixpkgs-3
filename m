From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add kmymoney
Date: Thu, 10 May 2018 19:58:33 +0000
Message-ID: <40300.patch.72ddde40c2ec@nixpkgs.nixlore.dev>
In-Reply-To: <40300@nixpkgs.nixlore.dev>
References: <40300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40300/commits/72ddde40c2ec95897c1b61eeb704c9dee450997d
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/kmymoney/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/applications/office/kmymoney/default.nix

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
new file mode 100644
index 000000000000..ea10df4e415f
--- /dev/null
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, fetchurl, pkgconfig, cmake,
+  extra-cmake-modules, ki18n, gpgme, qgpgme, qtbase, qtsvg,
+  plasma-framework, plasma-workspace, kcmutils, kitemmodels, karchive,
+  aqbanking, alkimia, kdiagram, kdewebkit, gwenhywfar,
+  kinit, makeWrapper, kcoreaddons, kfilemetadata, kio, kdbusaddons,
+  kiconthemes
+}:
+
+stdenv.mkDerivation rec {
+  name = "kmymoney-${version}";
+  version = "5.0.1";
+
+  src = fetchurl {
+    url = "http://download.kde.org/stable/kmymoney/${version}/src/${name}.tar.xz";
+    sha256 = "dd6e8fc22a48ddcb322565c8f385d6aa44d582cfcf6fe2ff3dc11fc0b6bd2ab1";
+  };
+
+  sourceRoot = "${name}";
+
+  nativeBuildInputs = [
+    pkgconfig cmake extra-cmake-modules
+  ];
+
+  propagatedBuildInputs = [
+    ki18n gpgme qgpgme kcoreaddons
+    qtbase qtsvg plasma-framework kcmutils kitemmodels karchive
+    alkimia kdiagram kdewebkit aqbanking gwenhywfar makeWrapper
+    kio kdbusaddons qtbase kfilemetadata kiconthemes
+  ];
+
+  patchPhase = ''
+      find . -name "*.h" -exec sed -i 's@#include <KItemModels@#include <KF5/KItemModels@g' {} \;
+  '';
+
+  meta = with stdenv.lib; {
+    description = "KDE personal money manager";
+    homepage = https://kmymoney.org/;
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ exi ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53649bd7eb55..3846a4c0fcd6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1300,6 +1300,10 @@ with pkgs;
 
   klaus = callPackage ../servers/web-apps/klaus { };
 
+  kmymoney = libsForQt5.callPackage ../applications/office/kmymoney {
+    inherit (kdeFrameworks) kdewebkit kinit;
+  };
+
   lcdproc = callPackage ../servers/monitoring/lcdproc { };
 
   languagetool = callPackage ../tools/text/languagetool {  };
