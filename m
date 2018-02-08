From: "Hamish Hutchings" <moredhel@aoeu.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add option to set group for traefik
Date: Thu, 08 Feb 2018 20:28:27 +0000
Message-ID: <34749.patch.0e23c1d01be4@nixpkgs.nixlore.dev>
In-Reply-To: <34749@nixpkgs.nixlore.dev>
References: <34749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34749/commits/0e23c1d01be4badcde4b98c02ffa7c925e954a19
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 4ede4fc20967..16fb421c993d 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -64,6 +64,12 @@ in {
       '';
     };
 
+    group = mkOption {
+      default = "docker";
+      type = types.string;
+      description = "set the group that traefik runs under";
+    };
+
     package = mkOption {
       default = pkgs.traefik;
       defaultText = "pkgs.traefik";
@@ -79,7 +85,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         PermissionsStartOnly = true;
-        ExecStart = ''${cfg.package.bin}/bin/traefik --configfile=${configFile}'';
+        ExecStart = ''${cfg.package.bin}/bin/traefik --configfile=${configFile} -l debug'';
         ExecStartPre = [
           ''${pkgs.coreutils}/bin/mkdir -p "${cfg.dataDir}"''
           ''${pkgs.coreutils}/bin/chmod 700 "${cfg.dataDir}"''
@@ -87,7 +93,7 @@ in {
         ];
         Type = "simple";
         User = "traefik";
-        Group = "traefik";
+        Group = cfg.group;
         Restart = "on-failure";
         StartLimitInterval = 86400;
         StartLimitBurst = 5;
