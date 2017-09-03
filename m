From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] docker module: add support for docker lvm plugin
Date: Sun, 03 Sep 2017 13:35:50 +0000
Message-ID: <28935.patch.43df7296f130@nixpkgs.nixlore.dev>
In-Reply-To: <28935@nixpkgs.nixlore.dev>
References: <28935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28935/commits/43df7296f13069564c624c489cd548382ad54a81
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/docker.nix | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 5a8a0e27436f..41861cb409ca 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -84,6 +84,14 @@ in
           '';
       };
 
+    plugins = {
+      lvm.enable = mkOption {
+        description = "Whether to enable docker lvm plugin";
+        type = types.bool;
+        default = false;
+      };
+    };
+
     extraOptions =
       mkOption {
         type = types.separatedString " ";
@@ -130,7 +138,8 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable (mkMerge [{
+  config = mkIf cfg.enable (mkMerge [
+    {
       environment.systemPackages = [ pkgs.docker ];
       users.extraGroups.docker.gid = config.ids.gids.docker;
       systemd.packages = [ pkgs.docker ];
@@ -186,6 +195,19 @@ in
         startAt = optional cfg.autoPrune.enable cfg.autoPrune.dates;
       };
     }
+    (mkIf cfg.plugins.lvm.enable {
+      systemd.services.docker-lvm-plugin = {
+        wantedBy = ["multi-user.target"];
+        after = ["docker.service"];
+
+        path = [pkgs.lvm2];
+
+        serviceConfig.ExecStart = "${pkgs.docker-lvm-plugin}/bin/docker-lvm-plugin";
+      };
+
+      systemd.sockets.docker-lvm-plugin.socketConfig.ListenStream = "/run/docker/plugins/lvm.sock";
+
+    })
   ]);
 
   imports = [
