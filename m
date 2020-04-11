From: "Maxine E. Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pico-8: init at 0.1.12c
Date: Sat, 11 Apr 2020 14:36:24 +0000
Message-ID: <84999.patch.81e4fee20e68@nixpkgs.nixlore.dev>
In-Reply-To: <84999@nixpkgs.nixlore.dev>
References: <84999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84999/commits/81e4fee20e68094df6de43909030b3097e86b4af
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pico-8/default.nix   | 73 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/games/pico-8/default.nix

diff --git a/pkgs/games/pico-8/default.nix b/pkgs/games/pico-8/default.nix
new file mode 100644
index 000000000000..f4615e406068
--- /dev/null
+++ b/pkgs/games/pico-8/default.nix
@@ -0,0 +1,73 @@
+{ stdenv, requireFile, unzip, makeDesktopItem, SDL2, xorg, libpulseaudio, systemd }:
+
+let
+  arch = if stdenv.system == "x86_64-linux"
+    then "amd64"
+    else "i386";
+
+  sha = if stdenv.system == "x86_64-linux"
+    then "b9d2e793dc6fee94ba4e5e202129dac40491df15dfd19dfe3d9e8884d624d384"
+    else "1cd578f6c50acb7ea95dcedc87c37f088aad8a5e5212e3a78c3d0d37cc70a780";
+
+  desktopItem = makeDesktopItem {
+    desktopName = "pico-8";
+    genericName = "pico-8 virtual console";
+    categories = "Game;";
+    exec = "pico8";
+    icon = "lexaloffle-pico8";
+    name = "pico8";
+    type = "Application";
+  };
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "pico-8";
+  version = "0.1.12c";
+
+  helpMsg = ''
+    We cannot download the full version automatically, as you require a license.
+    Once you have bought a license, you need to add your downloaded version to the nix store.
+    You can do this by using "nix-prefetch-url file://\$PWD/${pname}_${version}_${arch}.zip"
+    in the directory where you saved it.
+  '';
+
+  src = requireFile {
+    message = helpMsg;
+    name = "${pname}_${version}_${arch}.zip";
+    sha256 = sha;
+  };
+
+  buildInputs = [ unzip ];
+  phases = [ "unpackPhase" "installPhase" ];
+
+  libPath = stdenv.lib.makeLibraryPath [ stdenv.cc.cc.lib stdenv.cc.libc SDL2
+    xorg.libX11 xorg.libXinerama libpulseaudio ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/lib $out/share/applications $out/share/icons/hicolor/128x128/apps
+
+    install -t $out/bin -m755 -v pico8 
+    install -t $out/bin -m644 pico8.dat
+    install -t $out/share/icons/hicolor/128x128/apps -m644 lexaloffle-pico8.png
+
+    cp ${desktopItem}/share/applications/pico8.desktop \
+      $out/share/applications/pico8.desktop
+
+    ln -s ${systemd.lib}/lib/libudev.so.1 $out/lib/libudev.so.1
+
+    patchelf \
+      --interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      --set-rpath ${libPath}:$out/lib \
+      $out/bin/pico8
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tiny 2D, 4-bit colour fantasy console.";
+    homepage = "https://www.lexaloffle.com/pico-8.php";
+    license = licenses.unfree;
+    platforms = [ "i686-linux" "x86_64-linux" ];
+    maintainers = with maintainers; [ maxeaubrey ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1da0e2df115b..243127a17370 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4022,6 +4022,8 @@ in
 
   pgloader = callPackage ../development/tools/pgloader { };
 
+  pico-8 = callPackage ../games/pico-8 { };
+
   pigz = callPackage ../tools/compression/pigz { };
 
   pixz = callPackage ../tools/compression/pixz { };
