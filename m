From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/alsa: fix wrong use of mkIf
Date: Thu, 22 Feb 2018 19:18:20 +0000
Message-ID: <35355.patch.473cfed43d03@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355/commits/473cfed43d031ddb9520d0ff692448c4156f474c
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/alsa.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 64c1d7b19c96..ea1bdc622d2a 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -77,9 +77,11 @@ in
 
   ###### implementation
 
-  config = {
+  config = mkMerge [
+    ({
       sound.enable = mkDefault (!versionAtLeast config.system.stateVersion "18.03");
-    } // mkIf config.sound.enable {
+    })
+    (mkIf config.sound.enable {
 
     environment.systemPackages = [ alsaUtils ];
 
@@ -125,6 +127,6 @@ in
       ];
     };
 
-  };
+  })];
 
 }
