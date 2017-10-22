From: "Martin Potier" <martin.potier@relexsolutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xl2tpd: add the xl2tpOptions
Date: Sun, 22 Oct 2017 07:43:36 +0000
Message-ID: <30677.patch.9e7f349a9c3e@nixpkgs.nixlore.dev>
In-Reply-To: <30677@nixpkgs.nixlore.dev>
References: <30677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30677/commits/9e7f349a9c3eb77b38abdb5d943331ac8d1a6792
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option allows the user to give a full configuration file, and
bypass the — sometimes problematic — default configuration.
---
 nixos/modules/services/networking/xl2tpd.nix | 37 ++++++++++++--------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/xl2tpd.nix b/nixos/modules/services/networking/xl2tpd.nix
index 5e006c13f0d0..6332e217b2f9 100644
--- a/nixos/modules/services/networking/xl2tpd.nix
+++ b/nixos/modules/services/networking/xl2tpd.nix
@@ -7,6 +7,12 @@ with lib;
     services.xl2tpd = {
       enable = mkEnableOption "Whether xl2tpd should be run on startup.";
 
+      xl2tpOptions = mkOption {
+        type        = types.lines;
+        description = "The xl2tpd configuration file. Note that this will disable serverIp, clientRange, extraXl2tpOptions and extraPppdOptions";
+        default     = "";
+      };
+
       serverIp = mkOption {
         type        = types.string;
         description = "The server-side IP address.";
@@ -42,21 +48,22 @@ with lib;
       cfg = config.services.xl2tpd;
 
       # Config files from https://help.ubuntu.com/community/L2TPServer
-      xl2tpd-conf = pkgs.writeText "xl2tpd.conf" ''
-        [global]
-        ipsec saref = no
-
-        [lns default]
-        local ip = ${cfg.serverIp}
-        ip range = ${cfg.clientIpRange}
-        pppoptfile = ${pppd-options}
-        length bit = yes
-
-        ; Extra
-        ${cfg.extraXl2tpOptions}
-      '';
-
-      pppd-options = pkgs.writeText "ppp-options-xl2tpd.conf" ''
+      xl2tpd-conf = pkgs.writeText "xl2tpd.conf" (if (cfg.xl2tpOptions == "")
+        then ''
+          [global]
+          ipsec saref = no
+
+          [lns default]
+          local ip = ${cfg.serverIp}
+          ip range = ${cfg.clientIpRange}
+          pppoptfile = ${pppd-options}
+          length bit = yes
+
+          ; Extra
+          ${cfg.extraXl2tpOptions}
+        '' else cfg.xl2tpOptions);
+
+      pppd-options = mkIf (cfg.xl2tpOptions != "") pkgs.writeText "ppp-options-xl2tpd.conf" ''
         refuse-pap
         refuse-chap
         refuse-mschap
