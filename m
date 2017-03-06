From: "0bobthejanitor" <0bobthejanitor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add libqmlbind package
Date: Mon, 06 Mar 2017 03:17:58 +0000
Message-ID: <23547.patch.56c0b184687f@nixpkgs.nixlore.dev>
In-Reply-To: <23547@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547/commits/56c0b184687f879de08ef60c6be8538d6c91ed3c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libqmlbind/default.nix          | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/libraries/libqmlbind/default.nix

diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
new file mode 100644
index 000000000000..513886139028
--- /dev/null
+++ b/pkgs/development/libraries/libqmlbind/default.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchgit, doxygen, libxml2, qt57 }:
+
+stdenv.mkDerivation rec {
+  name = "libqmlbind-${version}";
+  version = "0.2.0";
+
+  src = fetchgit {
+    url = "https://github.com/seanchas116/libqmlbind";
+    rev = "7ca90d1993934cd7748da7ed89484802290b9489";
+    sha256 = "00wm9f6c2pa7587m84831171cwrvxp5y5ndcrr8w668nirnzwvsy";
+    deepClone = true;
+  };
+
+  nativeBuildInputs = [ doxygen ];
+  buildInputs = [ libxml2 qt57.full ];
+
+  preBuild = ''
+    pushd .
+    doxygen Doxyfile
+    popd
+  '';
+
+  configurePhase = ''
+    qmake -r
+  '';
+
+  installPhase = ''
+    mkdir -pv $out/lib
+    cp qmlbind/libqmlbind.so       $out/lib -av
+    cp qmlbind/libqmlbind.so.0     $out/lib -av
+    cp qmlbind/libqmlbind.so.0.2   $out/lib -av
+    cp qmlbind/libqmlbind.so.0.2.0 $out/lib -av
+
+    mkdir -pv $out/include/qmlbind
+    cp qmlbind/include/qmlbind/. $out/include/qmlbind -avr
+
+    mkdir -pv $out/share/doc/qmlbind
+    cp doc/. $out/share/doc/qmlbind -avr
+
+    mkdir -pv $out/share/qmlbind
+    mkdir -pv $out/share/qmlbind/test
+    mkdir -pv $out/share/qmlbind/testplugin
+    mkdir -pv $out/share/qmlbind/examples
+    cp test/. $out/share/qmlbind/test -avr
+    cp testplugin/. $out/share/qmlbind/testplugin -avr
+    cp examples/. $out/share/qmlbind/examples -avr
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/seanchas116/libqmlbind;
+    description = "C bindings for QML, used for binding to other languages";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b36f9cc80ab1..98d11d223160 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2742,6 +2742,8 @@ with pkgs;
   libqb = callPackage ../development/libraries/libqb { };
 
   libqmi = callPackage ../development/libraries/libqmi { };
+  
+  libqmlbind = callPackage ../development/libraries/libqmlbind { };
 
   libqrencode = callPackage ../development/libraries/libqrencode { };
 
