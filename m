From: "Hamish Hutchings" <moredhel@aoeu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Discord: add patch for discord.
Date: Wed, 06 Mar 2019 13:12:42 +0000
Message-ID: <56954.patch.e6310400cde6@nixpkgs.nixlore.dev>
In-Reply-To: <56954@nixpkgs.nixlore.dev>
References: <56954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56954/commits/e6310400cde6e6fbd37ff544dad22f5cc716d27c
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crostini compatibility
---
 .../networking/instant-messengers/discord/default.nix    | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 2f563cc07a85..50e73bc21b20 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
         patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
                  $out/opt/discord/Discord
 
+
         wrapProgram $out/opt/discord/Discord \
           "''${gappsWrapperArgs[@]}" \
           --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
@@ -43,13 +44,15 @@ stdenv.mkDerivation rec {
         ln -s $out/opt/discord/Discord $out/bin/
         ln -s $out/opt/discord/discord.png $out/share/pixmaps
 
-        ln -s "${desktopItem}/share/applications" $out/share/
+        mkdir -p $out/share/applications
+        substitute $desktopItem/share/applications/discord.desktop $out/share/applications/discord.desktop \
+          --subst-var out
         '';
 
     desktopItem = makeDesktopItem {
       name = pname;
-      exec = "Discord";
-      icon = pname;
+      exec = "@out@/bin/Discord";
+      icon = "@out@/share/pixmaps/discord.png";
       desktopName = "Discord";
       genericName = meta.description;
       categories = "Network;InstantMessaging;";
