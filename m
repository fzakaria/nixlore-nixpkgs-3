From: "David Craven" <david@craven.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] mist: init at 0.8.2
Date: Thu, 11 Aug 2016 19:33:04 +0000
Message-ID: <17670.patch.02107c983103@nixpkgs.nixlore.dev>
In-Reply-To: <17670@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670/commits/02107c983103f28b54bf59bf9371b827eadfd869
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/default.nix      |  1 +
 pkgs/applications/altcoins/mist-browser.nix | 76 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 3 files changed, 78 insertions(+)
 create mode 100644 pkgs/applications/altcoins/mist-browser.nix

diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
index f9ac3c554383..1d8d8f710f68 100644
--- a/pkgs/applications/altcoins/default.nix
+++ b/pkgs/applications/altcoins/default.nix
@@ -17,6 +17,7 @@ rec {
   dogecoind = callPackage ./dogecoin.nix { withGui = false; };
 
   go-ethereum = callPackage ./go-ethereum.nix { };
+  mist-browser = callPackage ./mist-browser.nix { };
 
   litecoin  = callPackage ./litecoin.nix { withGui = true; };
   litecoind = callPackage ./litecoin.nix { withGui = false; };
diff --git a/pkgs/applications/altcoins/mist-browser.nix b/pkgs/applications/altcoins/mist-browser.nix
new file mode 100644
index 000000000000..d2fed6533bb8
--- /dev/null
+++ b/pkgs/applications/altcoins/mist-browser.nix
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
+  name = "mist-browser-${version}";
+  version = "0.8.2";
+
+  platform = "linux64";
+  _name = "Mist-${platform}-${_version}";
+  _version = builtins.replaceStrings ["."] ["-"] version;
+
+  src = fetchurl {
+    url = "https://github.com/ethereum/mist/releases/download/${version}/${_name}.zip";
+    sha256 = "3a222dd76a3b9b8f5f768cae7e57258fc07cff138e95c9c566687b8547275fea";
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
index a20635ac479d..d711877b66c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12373,6 +12373,7 @@ in
   go-ethereum = self.altcoins.go-ethereum;
   parity = self.altcoins.parity;
   ethabi = self.altcoins.ethabi;
+  mist-browser = self.altcoins.mist-browser;
 
   aumix = callPackage ../applications/audio/aumix {
     gtkGUI = false;
