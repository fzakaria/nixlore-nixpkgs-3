From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zookeeper.service: add `autoStart` option
Date: Mon, 05 Feb 2018 08:37:24 +0000
Message-ID: <34613.patch.8ad227bf0ef0@nixpkgs.nixlore.dev>
In-Reply-To: <34613@nixpkgs.nixlore.dev>
References: <34613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34613/commits/8ad227bf0ef07551efaa24f19f17cc3887e48ef2
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/zookeeper.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/zookeeper.nix b/nixos/modules/services/misc/zookeeper.nix
index d85b5e4ec507..59732a6f24e3 100644
--- a/nixos/modules/services/misc/zookeeper.nix
+++ b/nixos/modules/services/misc/zookeeper.nix
@@ -106,13 +106,19 @@ in {
       '';
     };
 
+    autoStart = mkOption {
+      default = true;
+      type = types.bool;
+      description = "Whether the Zookeeper service should be started automatically.";
+    };
+
   };
 
 
   config = mkIf cfg.enable {
     systemd.services.zookeeper = {
       description = "Zookeeper Daemon";
-      wantedBy = [ "multi-user.target" ];
+      wantedBy = optional cfg.autoStart "multi-user.target";
       after = [ "network.target" ];
       environment = { ZOOCFGDIR = configDir; };
       serviceConfig = {
