From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] vdr: implement review comments
Date: Sat, 25 Nov 2017 22:28:27 +0000
Message-ID: <32050.patch.002e8dae7bfc@nixpkgs.nixlore.dev>
In-Reply-To: <32050@nixpkgs.nixlore.dev>
References: <32050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32050/commits/002e8dae7bfc26b9731ef82085efd7921679f189
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/vdr.nix | 57 ++++++-------------------
 1 file changed, 14 insertions(+), 43 deletions(-)

diff --git a/nixos/modules/services/hardware/vdr.nix b/nixos/modules/services/hardware/vdr.nix
index 7c40112a224d..e52af961a80a 100644
--- a/nixos/modules/services/hardware/vdr.nix
+++ b/nixos/modules/services/hardware/vdr.nix
@@ -13,7 +13,7 @@ in {
   options = {
 
     services.vdr = {
-      enable = mkEnableOption "VDR";
+      enable = mkEnableOption "enable VDR. Please put config into ${libDir}.";
 
       package = mkOption {
         type = types.package;
@@ -21,30 +21,15 @@ in {
         description = "Package to use.";
       };
 
-      shutdown = mkOption {
-        type = types.path;
-        default = pkgs.writeScript "vdr-shutdown" ''
-          #!${pkgs.stdenv.shell} -eu
-          next="$2"
-          if [ "$next" -eq 0 ]; then # no timer
-            next=86400 # one day
-          elif [ "$next" -lt 0 ]; then # recording is running
-            next=60 # one minute
-          fi
-          /run/wrappers/bin/sudo ${pkgs.utillinux}/bin/rtcwake -m off -s "$next"
-          '';
-        description = "Shutdown command";
-      };
-
       videoDir = mkOption {
         type = types.path;
         default = "/srv/vdr/video";
-        description = "Recording directory";
+        description = "Recording directory (must exist)";
       };
 
       extraArguments = mkOption {
-        type = types.str;
-        default = "";
+        type = types.listOf types.str;
+        default = [];
         description = "Additional command line arguments to pass to VDR.";
       };
     };
@@ -53,37 +38,23 @@ in {
   ###### implementation
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    system.activationScripts.vdr = ''
-      if ! [ -d /var/cache/vdr ]; then
-        mkdir -p /var/cache/vdr
-        chown vdr:vdr /var/cache/vdr
-      fi
-
-      if ! [ -d "${libDir}" ]; then
-        mkdir -p "${libDir}"
-        cp --dereference -r "${cfg.package}"/share/vdr/conf/* "${libDir}"
-        chown -R vdr:vdr "${libDir}"
-      fi
-
-      if ! [ -d "${cfg.videoDir}" ]; then
-        mkdir -p "${cfg.videoDir}"
-        chown vdr:vdr "${cfg.videoDir}"
-      fi
-    '';
-
-    security.sudo.configFile = ''
-      vdr ALL=(root) NOPASSWD:${pkgs.utillinux}/bin/rtcwake
-    '';
 
     systemd.services.vdr = {
       description = "VDR";
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/vdr --shutdown=\"${cfg.shutdown}\" --video=\"${cfg.videoDir}\" ${cfg.extraArguments}";
+        ExecStart = ''
+          ${cfg.package}/bin/vdr \
+            --video="${cfg.videoDir}" \
+            --config="${libDir}" \
+            ${escapeShellArgs cfg.extraArguments}
+        '';
         User = "vdr";
 
+        CacheDirectory = "vdr";
+
+        StateDirectory = "vdr";
+
         Restart = "on-failure";
       };
     };
