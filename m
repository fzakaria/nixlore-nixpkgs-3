From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/80] Do not fail to switch configuration if service does not start
Date: Thu, 23 May 2019 20:54:58 +0000
Message-ID: <61972.patch.cd049da3deda@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/cd049da3deda928a75012a047f356b86f5d38f4b
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/system/activation/switch-to-configuration-runit.pl  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/activation/switch-to-configuration-runit.pl b/nixos/modules/system/activation/switch-to-configuration-runit.pl
index 8d5d0281bc9b..1b342951bbf4 100644
--- a/nixos/modules/system/activation/switch-to-configuration-runit.pl
+++ b/nixos/modules/system/activation/switch-to-configuration-runit.pl
@@ -186,7 +186,7 @@ if ( $totalActions == 0 ) {
         print "Start $unit\n";
 
         if ( $action ne "dry-activate" ) {
-            system("sv start /run/current-services/$unit") == 0 or exit 1;
+            system("sv start /run/current-services/$unit") # Do not fail on failed services
         }
     }
 }
