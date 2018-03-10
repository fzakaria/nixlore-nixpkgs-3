From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scriptcommunicator: init at 05.10
Date: Sat, 10 Mar 2018 12:06:11 +0000
Message-ID: <36747.patch.477eac98482f@nixpkgs.nixlore.dev>
In-Reply-To: <36747@nixpkgs.nixlore.dev>
References: <36747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36747/commits/477eac98482f8f34294a2f17765977549cfcf553
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/scriptcommunicator/default.nix | 91 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/tools/misc/scriptcommunicator/default.nix

diff --git a/pkgs/tools/misc/scriptcommunicator/default.nix b/pkgs/tools/misc/scriptcommunicator/default.nix
new file mode 100644
index 000000000000..b164cec8545b
--- /dev/null
+++ b/pkgs/tools/misc/scriptcommunicator/default.nix
@@ -0,0 +1,91 @@
+{ stdenv
+, fetchFromGitHub, qmake, pkgconfig
+, libpng, zlib, unzip
+, qtbase, qttools, qtserialport, qtscript, qtmultimedia
+, makeWrapper, makeDesktopItem
+}:
+
+let
+  pname = "scriptcommunicator";
+  version = "05.10";
+
+  desktopItem = makeDesktopItem {
+    name = "ScriptCommunicator";
+    exec = "${pname}";
+    icon = "$out/share/scriptcommunicator/images/main_32x32.png";
+    comment = "Scriptable data terminal"; 
+    desktopName = "ScriptCommunicator";
+    genericName = "Data Terminal";
+    categories = "Network;";
+  };
+
+in stdenv.mkDerivation rec {
+
+  inherit pname version;
+
+  nativeBuildInputs = [ unzip qmake makeWrapper ];
+  buildInputs = [  qtserialport qtscript qtmultimedia ];
+
+  # we want QtDesigner available to create UI
+  propagatedBuildInputs = [ qttools ]; 
+
+  src = fetchFromGitHub {
+    owner = "szieke";
+    repo = "ScriptCommunicator_serial-terminal";
+    rev = "Release_${stdenv.lib.replaceStrings ["."] ["_"] version}";
+    sha256 = "0v6lh5di5pxkqklp3iyvdqmr7w66c7xdd1r8lkk43sh7w7jnbvc9";
+  };
+
+  sourceRoot = "source/ScriptCommunicator";
+
+  buildPhase = ''
+    cd DeleteFolder/DeleteFolder
+    qmake DeleteFolder.pro
+    make
+    cd ../..
+    
+    cd ScriptEditor
+    qmake ScriptEditor.pro
+    make
+    cd ..
+
+    qmake ScriptCommunicator.pro
+    make
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/scriptcommunicator,lib}
+
+    cp -a ScriptEditor/apiFiles exampleScripts images templates test $out/share/scriptcommunicator
+    cp ScriptEditor/ScriptEditor $out/share/scriptcommunicator/
+    cp DeleteFolder/DeleteFolder/DeleteFolder $out/share/scriptcommunicator/
+    cp ScriptCommunicator $out/share/scriptcommunicator/
+    cp documentation/Manual_ScriptCommunicator.pdf $out/share/scriptcommunicator/
+      
+    makeWrapper $out/share/scriptcommunicator/ScriptCommunicator $out/bin/scriptcommunicator \
+      --suffix PATH ':' "$out/share/scriptcommunicator"
+
+    # Install desktop file
+    mkdir -p $out/share/applications
+    ln -s ${desktopItem}/share/applications/* $out/share/applications/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Scriptable data terminal which supports several interfaces";
+    longDescription = ''
+      In addition to the simple sending and receiving of data ScriptCommunicator
+      has a QtScript (similar to JavaScript) interface.
+      This script interface has following features:
+      - Scripts can send and receive data with the main interface.
+      - In addition to the main interface scripts can create and use own interfaces
+      (serial port (RS232, USB to serial), UDP, TCP client, TCP server, PCAN and SPI/I2C).
+      - Scripts can use their own GUI (GUI files which have been created with QtDesigner
+        (is included) or QtCreator).
+      - Multiple plot windows can be created by scripts (QCustomPlot from Emanuel Eichhammer is used)
+    '';
+    homepage = https://scriptcommunicator.sourceforge.io;
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.genesis ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe75119d9b8c..a7c37830c201 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12779,6 +12779,8 @@ in
 
   sbc = callPackage ../development/libraries/sbc { };
 
+  scriptcommunicator = libsForQt5.callPackage ../tools/misc/scriptcommunicator { };
+
   schroedinger = callPackage ../development/libraries/schroedinger { };
 
   SDL = callPackage ../development/libraries/SDL ({
