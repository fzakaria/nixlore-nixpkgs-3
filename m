From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Added makeWrapper suggestion
Date: Fri, 28 Dec 2018 15:40:55 +0000
Message-ID: <53013.patch.fd121cdd8806@nixpkgs.nixlore.dev>
In-Reply-To: <53013@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013/commits/fd121cdd8806d7ed25c1b689ad63eea0ff71e139
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/robotics/betaflight-configurator/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/robotics/betaflight-configurator/default.nix b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
index 6220206b1a37..2cedb7aeca4b 100644
--- a/pkgs/applications/science/robotics/betaflight-configurator/default.nix
+++ b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, unzip, runtimeShell, makeDesktopItem, nwjs, wrapGAppsHook, gsettings-desktop-schemas, gtk3 }:
+{stdenv, fetchurl, unzip, runtimeShell, makeDesktopItem, makeWrapper, nwjs, wrapGAppsHook, gsettings-desktop-schemas, gtk3 }:
 
 let
   strippedName = "betaflight-configurator";
@@ -32,12 +32,7 @@ stdenv.mkDerivation rec {
     cp icon/*_icon_128.png $out/share/icons/${strippedName}-icon.png
     cp -r ${desktopItem}/share/applications $out/share/
 
-    cat >$out/bin/${strippedName}<<EOL
-    #!${runtimeShell}
-
-    ${nwjs}/bin/nw $out/opt/${strippedName} 
-    EOL
-    chmod +x $out/bin/${strippedName}
+    makeWrapper ${nwjs}/bin/nw $out/bin/${strippedName} --add-flags $out/opt/${strippedName}
   '';
 
   meta = with stdenv.lib; {
