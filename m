From: "Robin Stumm" <dermetfan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix parent commit
Date: Sat, 31 Dec 2016 01:05:43 +0000
Message-ID: <21538.patch.b81314a271a9@nixpkgs.nixlore.dev>
In-Reply-To: <21538@nixpkgs.nixlore.dev>
References: <21538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21538/commits/b81314a271a96006dcc76d9f86322076bd2862f1
X-GitHub-Login: dermetfan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 65997e96dd1b..53786dbc6270 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -76,7 +76,7 @@ in
 
   ###### implementation
 
-  config = mkIf config.sound.mediaKeys.enable {
+  config = mkIf config.sound.enable {
 
     environment.systemPackages = [ alsaUtils ];
 
