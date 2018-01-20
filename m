From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ckb: Add option to restrict access to the devices to a particular group
Date: Sat, 20 Jan 2018 00:00:42 +0000
Message-ID: <34064.patch.6ecd930919a6@nixpkgs.nixlore.dev>
In-Reply-To: <34064@nixpkgs.nixlore.dev>
References: <34064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34064/commits/6ecd930919a60c6747cae8cc6111ade088d554aa
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/ckb.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/ckb.nix b/nixos/modules/hardware/ckb.nix
index 8429572a8822..6a72dcfb34fe 100644
--- a/nixos/modules/hardware/ckb.nix
+++ b/nixos/modules/hardware/ckb.nix
@@ -10,6 +10,15 @@ in
     options.hardware.ckb = {
       enable = mkEnableOption "the Corsair keyboard/mouse driver";
 
+      gid = mkOption {
+        type = types.nullOr types.int;
+        default = null;
+        example = 100;
+        description = ''
+          Limit access to the ckb daemon to a particular group.
+        '';
+      };
+
       package = mkOption {
         type = types.package;
         default = pkgs.ckb;
@@ -26,7 +35,7 @@ in
       systemd.services.ckb = {
         description = "Corsair Keyboard Daemon";
         wantedBy = ["multi-user.target"];
-        script = "${cfg.package}/bin/ckb-daemon";
+        script = "${cfg.package}/bin/ckb-daemon${optionalString (cfg.gid != null) " --gid=${builtins.toString cfg.gid}"}";
         serviceConfig = {
           Restart = "always";
           StandardOutput = "syslog";
