From: "Yegor Timoshenko" <yegortimoshenko@transumption.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ledger-live-desktop: add desktop item, address review
Date: Thu, 06 Jun 2019 05:25:45 +0000
Message-ID: <62753.patch.598b6b5c66cc@nixpkgs.nixlore.dev>
In-Reply-To: <62753@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753/commits/598b6b5c66cc1a9e04f1b8733bfc88b81a69d3c2
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../altcoins/ledger-live-desktop/default.nix  | 42 +++++++++++--------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
index 40f29b7286e8..1377342c9a00 100644
--- a/pkgs/applications/altcoins/ledger-live-desktop/default.nix
+++ b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
@@ -1,42 +1,48 @@
-{
- stdenv,
- appimage-run,
- fetchurl,
- runtimeShell,
-}:
+{ stdenv, fetchurl, makeDesktopItem, makeWrapper, appimage-run }:
 
 stdenv.mkDerivation rec {
-  github-user = "LedgerHQ";
   pname = "ledger-live-desktop";
   version = "1.9.1";
 
   src = fetchurl {
-    url = "https://github.com/${github-user}/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
+    url = "https://github.com/LedgerHQ/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
     sha256 = "0b919ilvv3zi17fnzngnnmg28dxqlq0dvj3fdvb50kh3ibrhdcfz";
   };
 
+  nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ appimage-run ];
 
+  desktopIcon = fetchurl {
+    url = "https://raw.githubusercontent.com/LedgerHQ/${pname}/v${version}/build/icon.png";
+    sha256 = "1mmfaf0yk7xf1kgbs3ka8wsbz1qgh60xj6z91ica1i7lw2qbdd5h";
+  };
+
+  desktopItem = makeDesktopItem {
+    name = pname;
+    exec = "${placeholder "out"}/bin/${pname}";
+    icon = pname;
+    desktopName = "Ledger Live";
+    categories = "Utility;";
+  };
+
   unpackPhase = ":";
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,share}
-    cp $src $out/share/${pname}
-    echo "#!${runtimeShell}" > $out/bin/${pname}
-    echo "${appimage-run}/bin/appimage-run $out/share/${pname}" >> $out/bin/${pname}
-    chmod +x $out/bin/${pname} $out/share/${pname}
+    ${desktopItem.buildCommand}
+    install -D $src $out/share/${src.name}
+    install -Dm -x ${desktopIcon} \
+      $out/share/icons/hicolor/1024x1024/apps/${pname}.png
+    makeWrapper ${appimage-run}/bin/appimage-run $out/bin/${pname} \
+      --add-flags $out/share/${src.name}
 
     runHook postInstall
   '';
 
   meta = with stdenv.lib; {
-    description = ''
-    The companion to your Ledger hardware wallet
-    Easily set up and manage your Ledger device
-    '';
-    homepage = https://www.ledger.com/live;
+    description = "Wallet app for Ledger Nano S and Ledger Blue";
+    homepage = "https://www.ledger.com/live";
     license = licenses.mit;
     maintainers = with maintainers; [ thedavidmeister ];
     platforms = [ "x86_64-linux" ];
