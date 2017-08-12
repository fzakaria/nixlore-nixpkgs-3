From: "Jean-Pierre PRUNARET" <jean-pierre+git@prunetwork.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] munin: scripts need to be executable in otder to build a wrapper
Date: Sat, 12 Aug 2017 20:25:35 +0000
Message-ID: <28208.patch.1def0be0b8ee@nixpkgs.nixlore.dev>
In-Reply-To: <28208@nixpkgs.nixlore.dev>
References: <28208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28208/commits/1def0be0b8ee636a13592ba9bacd21586bc98194
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Builder called die: Cannot wrap
/nix/store/XXX-munin-available-plugins/plugin.sh because it is not an
executable file"
---
 nixos/modules/services/monitoring/munin.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/munin.nix b/nixos/modules/services/monitoring/munin.nix
index b26bcba64059..fde4bb28fa97 100644
--- a/nixos/modules/services/monitoring/munin.nix
+++ b/nixos/modules/services/monitoring/munin.nix
@@ -26,7 +26,12 @@ let
 
       for file in $out/*; do
         case "$file" in
-            plugin.sh) continue;;
+            */plugin.sh)
+              chmod +x $file
+              continue;;
+            */plugins.history)
+              chmod +x $file
+              continue;;
         esac
 
         # read magic makers from the file
