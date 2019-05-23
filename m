From: "Roman Kuznetsov" <roman@kuznero.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] vnote: init at 2.5
Date: Thu, 23 May 2019 22:12:40 +0000
Message-ID: <61977.patch.eb5acef89ad7@nixpkgs.nixlore.dev>
In-Reply-To: <61977@nixpkgs.nixlore.dev>
References: <61977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61977/commits/eb5acef89ad74ebef0a67c7a3c3da3725c4dca0a
X-GitHub-Login: kuznero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/vnote/default.nix | 63 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/applications/office/vnote/default.nix

diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
new file mode 100644
index 000000000000..7ebf0e047b61
--- /dev/null
+++ b/pkgs/applications/office/vnote/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchFromGitHub, qt5, makeDesktopItem }:
+
+let
+  description = "A note-taking application that knows programmers and Markdown better";
+  desktopItem = makeDesktopItem {
+    name = "VNote";
+    exec = "vnote";
+    icon = "vnote";
+    comment = description;
+    desktopName = "VNote";
+    categories = "Office";
+  };
+in stdenv.mkDerivation rec {
+  version = "2.5";
+  name = "vnote-${version}";
+
+  src = fetchFromGitHub {
+    owner = "tamlok";
+    repo = "vnote";
+    fetchSubmodules = true;
+    rev = "8d780bd5898464139e252623ffaccd966e093ff1";
+    sha256 = "17nl4z1k24wfl18f6fxs2chsmxc2526ckn5pddi2ckirbiwqwm60";
+  };
+
+  configurePhase = ''
+    mkdir build
+    cd build
+    qmake ../VNote.pro
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./src/VNote $out/bin/vnote
+
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications
+
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    cp ../src/resources/icons/vnote.svg $out/share/icons/hicolor/scalable/apps/vnote.svg
+    mkdir -p $out/share/icons/hicolor/16x16/apps
+    cp ../src/resources/icons/16x16/vnote.png $out/share/icons/hicolor/16x16/apps/vnote.png
+    mkdir -p $out/share/icons/hicolor/32x32/apps
+    cp ../src/resources/icons/32x32/vnote.png $out/share/icons/hicolor/32x32/apps/vnote.png
+    mkdir -p $out/share/icons/hicolor/48x48/apps
+    cp ../src/resources/icons/48x48/vnote.png $out/share/icons/hicolor/48x48/apps/vnote.png
+    mkdir -p $out/share/icons/hicolor/64x64/apps
+    cp ../src/resources/icons/64x64/vnote.png $out/share/icons/hicolor/64x64/apps/vnote.png
+    mkdir -p $out/share/icons/hicolor/128x128/apps
+    cp ../src/resources/icons/128x128/vnote.png $out/share/icons/hicolor/128x128/apps/vnote.png
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+    cp ../src/resources/icons/256x256/vnote.png $out/share/icons/hicolor/256x256/apps/vnote.png
+  '';
+
+  buildInputs = [ qt5.full ];
+
+  meta = with stdenv.lib; {
+    inherit description;
+    homepage = https://tamlok.github.io/vnote;
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.kuznero ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e23e812db2e0..af81d3ffabfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23704,6 +23704,8 @@ in
 
   ib-controller = callPackage ../applications/office/ib/controller { jdk=oraclejdk8; };
 
+  vnote = callPackage ../applications/office/vnote { };
+
   ssh-audit = callPackage ../tools/security/ssh-audit { };
 
   thermald = callPackage ../tools/system/thermald { };
