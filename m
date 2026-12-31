From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/nh: adopt by manic-systems team
Date: Thu, 31 Dec 2026 15:01:23 +0000
Message-ID: <609856.patch.d7fbbbbbb38a@nixpkgs.nixlore.dev>
In-Reply-To: <609856@nixpkgs.nixlore.dev>
References: <609856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609856/commits/d7fbbbbbb38a018024a13bf8ea78bc7d09969148
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index baf8d920061f..b6a8a75c8449 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -8,12 +8,13 @@ let
   cfg = config.programs.nh;
 in
 {
-  meta.maintainers = with lib.maintainers; [
-    NotAShelf
-    mdaniels5757
-    viperML
-    faukah
-  ];
+  meta = {
+    maintainers = with lib.maintainers; [
+      mdaniels5757
+      viperML
+    ];
+    teams = [ lib.teams.manic-systems ];
+  };
 
   options.programs.nh = {
     enable = lib.mkEnableOption "nh, yet another Nix CLI helper";
