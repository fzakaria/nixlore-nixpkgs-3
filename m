From: "silvester" <silvester@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enpass | init at 5.3.0
Date: Thu, 22 Sep 2016 18:03:36 +0000
Message-ID: <18844.patch.4e6bb52a4518@nixpkgs.nixlore.dev>
In-Reply-To: <18844@nixpkgs.nixlore.dev>
References: <18844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18844/commits/4e6bb52a4518536b9d0fea0f75708d3437af79a5
X-GitHub-Login: s1lvester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/enpass/default.nix | 68 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/misc/enpass/default.nix

diff --git a/pkgs/applications/misc/enpass/default.nix b/pkgs/applications/misc/enpass/default.nix
new file mode 100644
index 000000000000..d778d077e4ff
--- /dev/null
+++ b/pkgs/applications/misc/enpass/default.nix
@@ -0,0 +1,68 @@
+{ stdenv, fetchurl, makeWrapper, dpkg, dbus, libpulseaudio, 
+  glib, lsof, libX11, libXScrnSaver, qt5, zlib, mesa_noglu,
+  openssl, libxcb, libXi, libXmu }:
+
+stdenv.mkDerivation rec {
+  name = "enpass-${version}";
+  version = "5.3.0";
+
+  src = fetchurl {
+    url = "http://repo.sinew.in/pool/main/e/enpass/enpass_${version}_amd64.deb";
+    sha256 = "d9da061c6456281da836bdd78bdb7baeced4b7f1805bb2495e4f1d15038cf86b";
+  };
+
+  deps = [ lsof 
+           libX11 
+           libXScrnSaver 
+           libXi
+           libXmu
+           libxcb
+           stdenv.cc.cc
+           dbus
+           glib
+           zlib
+           mesa_noglu
+           libpulseaudio
+           qt5.qtbase
+           openssl
+         ];
+
+  nativeBuildInputs = [ dpkg makeWrapper ];
+
+  unpackPhase = "true";
+
+  installPhase = 
+    ''
+      librarypath="${stdenv.lib.makeLibraryPath deps}:$out/opt/Enpass/lib:$out/opt/Enpass/plugins/sqldrivers"
+
+      # extract the debian package
+      dpkg-deb -x $src $out
+
+      mkdir -p $out/bin
+      #ln -s $out/opt/Enpass/bin/runenpass.sh $out/bin/enpass
+      ln -s $out/opt/Enpass/bin/Enpass $out/bin/enpass
+
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "$librarypath" $out/opt/Enpass/bin/Enpass
+      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+        --set-rpath "$librarypath" $out/opt/Enpass/bin/EnpassHelper/EnpassHelper
+
+        wrapProgram $out/opt/Enpass/bin/Enpass \
+        --prefix LD_LIBRARY_PATH : "$librarypath" \
+        --prefix QT_PLUGIN_PATH : "$out/opt/Enpass/plugins:$QT_PULGIN_PATH" \
+        --prefix QT_QPA_PLATFORM_PLUGIN_PATH : "$out/opt/Enpass/plugins/platforms"
+
+        wrapProgram $out/opt/Enpass/bin/EnpassHelper/EnpassHelper \
+        --prefix LD_LIBRARY_PATH : "$librarypath" \
+        --prefix QT_PLUGIN_PATH : "$out/opt/Enpass/plugins:$QT_PLUGIN_PATH" \
+        --prefix QT_QPA_PLATFORM_PLUGIN_PATH : "$out/opt/Enpass/plugins/platforms"
+    '';
+
+  meta = with stdenv.lib; {
+    description = "A cross-platform password manager";
+    homepage = https://enpass.io/;
+    license = licenses.unfreeRedistributable;
+    maintainers = [ maintainers.s1lvester ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a36b01f1324c..9e456cc77f4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1502,6 +1502,8 @@ in
 
   encfs = callPackage ../tools/filesystems/encfs { };
 
+  enpass = callPackage ../applications/misc/enpass { };
+
   enscript = callPackage ../tools/text/enscript { };
 
   entr = callPackage ../tools/misc/entr { };
