From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genymotion: init at 2.7.2
Date: Sat, 23 Jul 2016 12:25:33 +0000
Message-ID: <17203.patch.40c533834004@nixpkgs.nixlore.dev>
In-Reply-To: <17203@nixpkgs.nixlore.dev>
References: <17203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17203/commits/40c5338340043dcc28acd3edd10da23ca89aa3d8
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/mobile/genymotion/default.nix | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/mobile/genymotion/default.nix

diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
new file mode 100644
index 000000000000..f21c25a60f7c
--- /dev/null
+++ b/pkgs/development/mobile/genymotion/default.nix
@@ -0,0 +1,73 @@
+{ stdenv, requireFile, makeWrapper, which, zlib, mesa_noglu, glib, xorg, libxkbcommon
+# For glewinfo
+, libXmu, libXi, libXext }:
+
+let
+  packages = [
+    stdenv.cc.cc zlib glib xorg.libX11 libxkbcommon libXmu libXi libXext
+  ];
+  libPath = "${stdenv.lib.makeLibraryPath packages}:${mesa_noglu.driverLink}/lib";
+in
+stdenv.mkDerivation rec {
+  name = "genymotion-${version}";
+  version = "2.7.2";
+  src = requireFile {
+    url = https://www.genymotion.com/account/login/;
+    name = "genymotion-${version}-linux_x64.bin";
+    sha256 = "0j1dzry6wf6cw3yr318z81rmj79r6w5l6vpilm7m9h786jrgywa1";
+  };
+
+  buildInputs = [ makeWrapper which ];
+
+  unpackPhase = ''
+    mkdir ${name}
+    echo "y" | sh $src -d ${name}
+    sourceRoot=${name}
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin $out/libexec
+    mv genymotion $out/libexec/
+  '';
+
+  fixupPhase = ''
+    patchInterpreter() {
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        "$out/libexec/genymotion/$1"
+    }
+
+    patchExecutable() {
+      patchInterpreter "$1"
+      makeWrapper "$out/libexec/genymotion/$1" "$out/bin/$1" \
+        --set "LD_LIBRARY_PATH" "${libPath}"
+    }
+
+    patchTool() {
+      patchInterpreter "tools/$1"
+      wrapProgram "$out/libexec/genymotion/tools/$1" \
+        --set "LD_LIBRARY_PATH" "${libPath}"
+    }
+
+    patchExecutable genymotion
+    patchExecutable player
+
+    patchTool adb
+    patchTool aapt
+    patchTool glewinfo
+
+    rm $out/libexec/genymotion/libxkbcommon*
+  '';
+
+  meta = {
+    description = "Fast and easy Android emulation";
+    longDescription = ''
+      Genymotion is a relatively fast Android emulator which comes with
+      pre-configured Android (x86 with OpenGL hardware acceleration) images,
+      suitable for application testing.
+     '';
+    homepage = https://www.genymotion.com/;
+    license = stdenv.lib.licenses.unfree;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.puffnfresh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11c15d813577..a3bd5128b658 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -478,6 +478,8 @@ in
 
   elvish = callPackage ../shells/elvish { };
 
+  genymotion = callPackage ../development/mobile/genymotion { };
+
   grc = callPackage ../tools/misc/grc { };
 
   green-pdfviewer = callPackage ../applications/misc/green-pdfviewer {
