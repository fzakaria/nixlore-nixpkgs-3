From: "David Craven" <david@craven.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mist: init at 0.4.0
Date: Sun, 21 Feb 2016 18:35:31 +0000
Message-ID: <13246.patch.e4ce83330473@nixpkgs.nixlore.dev>
In-Reply-To: <13246@nixpkgs.nixlore.dev>
References: <13246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13246/commits/e4ce833304733fb0af0064b6762070841c258cbf
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../altcoins/ethereum/default.nix             |  2 +
 pkgs/applications/altcoins/ethereum/mist.nix  | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 3 files changed, 79 insertions(+)
 create mode 100644 pkgs/applications/altcoins/ethereum/mist.nix

diff --git a/pkgs/applications/altcoins/ethereum/default.nix b/pkgs/applications/altcoins/ethereum/default.nix
index 650e39d80d87..3aa5b1fde42a 100644
--- a/pkgs/applications/altcoins/ethereum/default.nix
+++ b/pkgs/applications/altcoins/ethereum/default.nix
@@ -4,4 +4,6 @@ rec {
 
   geth = callPackage ./geth.nix {};
 
+  mist = callPackage ./mist.nix {};
+
 }
diff --git a/pkgs/applications/altcoins/ethereum/mist.nix b/pkgs/applications/altcoins/ethereum/mist.nix
new file mode 100644
index 000000000000..8eb3a2e03e25
--- /dev/null
+++ b/pkgs/applications/altcoins/ethereum/mist.nix
@@ -0,0 +1,76 @@
+{ pkgs, stdenv, fetchurl, unzip, buildEnv, makeWrapper, makeDesktopItem, geth }:
+
+let
+  mistEnv = buildEnv {
+      name = "env-mist";
+      paths = with pkgs; [
+        stdenv.cc.cc glib dbus gtk atk pango freetype
+        fontconfig gdk_pixbuf cairo cups expat alsaLib
+        nspr gnome.GConf nss libnotify libcap geth systemd
+        xorg.libXrender xorg.libX11 xorg.libXext xorg.libXdamage
+        xorg.libXtst xorg.libXcomposite xorg.libXi xorg.libXfixes
+        xorg.libXrandr xorg.libXcursor
+      ];
+    };
+in
+stdenv.mkDerivation rec {
+  name = "mist-${version}";
+  version = "0.4.0";
+
+  platform = "linux64";
+  _name = "Ethereum-Wallet-${platform}-${_version}";
+  _version = builtins.replaceStrings ["."] ["-"] version;
+
+  src = fetchurl {
+    url = "https://github.com/ethereum/mist/releases/download/${version}/${_name}.zip";
+    sha256 = "0kknxc9hzlhkfpw6fm0qif7sc7h4wdhphmczai9sq8xbz7smgyvj";
+  };
+
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/ethereum/mist/master/icons/wallet/icon.png";
+    sha256 = "127yznh6f35wxcgbrkk5kim6py284z34rm0mb08qk0ff0akjk77z";
+  };
+
+  phases = [ "unpackPhase" "installPhase" ];
+  buildInputs = [ mistEnv unzip makeWrapper ];
+
+  installPhase = ''
+    unzip "$src"
+    mv "$PWD/${_name}" "$out"
+    rm "$out/resources/node/geth/geth"
+    ln -s "${geth}/bin/geth" "$out/resources/node/geth/geth"
+
+    chmod +x "$out/Ethereum-Wallet"
+    chmod +x "$out/libnode.so"
+
+    patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
+      "$out/Ethereum-Wallet"
+
+    mkdir "$out/bin"
+    ln -s "$out/Ethereum-Wallet" "$out/bin/mist"
+
+    wrapProgram $out/bin/mist \
+      --prefix "LD_LIBRARY_PATH" : "${mistEnv}/lib:${mistEnv}/lib64"
+
+    mkdir -p "$out/share/applications"
+    cp -r "${desktopItem}/share/applications" "$out/share/"
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "mist";
+    exec = "mist";
+    icon = "${icon}";
+    desktopName = "Mist";
+    genericName = "Mist Browser";
+    comment = meta.description;
+    categories = "Categories=Internet;Other;";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Ethereum wallet";
+    homepage = "https://ethereum.org/";
+    maintainers = with maintainers; [ dvc ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa0051f4e96f..f00de600c876 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11371,6 +11371,7 @@ let
 
   ethereum = recurseIntoAttrs ( callPackage ../applications/altcoins/ethereum {} );
   geth = ethereum.geth;
+  mist = ethereum.mist;
 
   aumix = callPackage ../applications/audio/aumix {
     gtkGUI = false;
