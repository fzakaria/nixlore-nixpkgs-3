From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] nix: add mayflower to binaryCachePublicKeys correctly
Date: Wed, 23 Nov 2016 17:17:04 +0000
Message-ID: <20659.patch.6da8e80d1961@nixpkgs.nixlore.dev>
In-Reply-To: <20659@nixpkgs.nixlore.dev>
References: <20659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20659/commits/6da8e80d1961ff42e611dd16dc429602667f3ee7
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 82cbd10db855..f8d0225fd7db 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -267,7 +267,7 @@ in
 
       binaryCachePublicKeys = mkOption {
         type = types.listOf types.str;
-        default = [ "hydra.mayflower.de:9knPU2SJ2xyI0KTJjtUKOGUVdR2/3cOB4VNDQThcfaY=" ];
+        default = [];
         example = [ "hydra.nixos.org-1:CNHJZBh9K4tP3EKF6FkkgeVYsS3ohTl+oS0Qa8bezVs=" ];
         description = ''
           List of public keys used to sign binary caches. If
@@ -331,8 +331,10 @@ in
   ###### implementation
 
   config = {
-
-    nix.binaryCachePublicKeys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
+    nix.binaryCachePublicKeys = [
+      "hydra.mayflower.de:9knPU2SJ2xyI0KTJjtUKOGUVdR2/3cOB4VNDQThcfaY="
+      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
+    ];
 
     environment.etc."nix/nix.conf".source = nixConf;
 
