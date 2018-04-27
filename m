From: "hlolli" <hlolli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocketchat: supress electron-updater
Date: Fri, 27 Apr 2018 13:58:38 +0000
Message-ID: <39604.patch.bf7a176651bf@nixpkgs.nixlore.dev>
In-Reply-To: <39604@nixpkgs.nixlore.dev>
References: <39604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39604/commits/bf7a176651bfa4a396eb42c09d10dc798913def9
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rocketchat/default.nix    | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/rocketchat/default.nix b/pkgs/applications/networking/instant-messengers/rocketchat/default.nix
index 3365b9a13ba6..b11e5f63e096 100644
--- a/pkgs/applications/networking/instant-messengers/rocketchat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/rocketchat/default.nix
@@ -70,6 +70,11 @@ in stdenv.mkDerivation {
     # Fix the desktop link
     substituteInPlace $out/share/applications/rocketchat.desktop \
       --replace /opt/Rocket.Chat+/rocketchat $out/bin/rocketchat
+
+    # Fix electron-updater warnings, must take exact same amount of
+    # characters, otherwise the aspar archive breaks
+    sed -i 's/    checkForUpdates();/\/\/  checkForUpdates();/' \
+        $out/lib/rocketchat/resources/app.asar
     
   '';
    
@@ -78,6 +83,7 @@ in stdenv.mkDerivation {
     homepage = https://rocket.chat;
     license = licenses.mit;
     platforms = [ "x86_64-linux" ];
+    maintainers = [ maintainers.hlolli ];
   };
 
 }
