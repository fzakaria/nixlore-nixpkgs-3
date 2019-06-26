From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/networking: add additional ntp options
Date: Wed, 26 Jun 2019 18:02:30 +0000
Message-ID: <63821.patch.21bb5b753db2@nixpkgs.nixlore.dev>
In-Reply-To: <63821@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821/commits/21bb5b753db2f96d814e342fd4b81e127fe2eff4
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/ntp/ntpd.nix  | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd.nix b/nixos/modules/services/networking/ntp/ntpd.nix
index 1197c84f0459..dfa96746be98 100644
--- a/nixos/modules/services/networking/ntp/ntpd.nix
+++ b/nixos/modules/services/networking/ntp/ntpd.nix
@@ -23,6 +23,8 @@ let
     restrict -6 ::1
 
     ${toString (map (server: "server " + server + " iburst\n") cfg.servers)}
+
+    ${cfg.extraConfig}
   '';
 
   ntpFlags = "-c ${configFile} -u ${ntpUser}:nogroup ${toString cfg.extraFlags}";
@@ -88,6 +90,22 @@ in
         default = [];
       };
 
+      extraConfig = mkOption {
+        type = types.lines;
+        default = "";
+        description = ''
+          Extra configuration directives that should be added to
+          <literal>ntp.conf</literal>
+        '';
+      };
+
+      package  = mkOption  {
+        type = types.package;
+        description = "Which NTP Package to use.";
+        example = literalExample "pkgs.ntpsec";
+        default = pkgs.ntp;
+        defaultText = "pkgs.ntp";
+      };
     };
 
   };
@@ -99,7 +117,7 @@ in
     meta.maintainers = with lib.maintainers; [ thoughtpolice ];
 
     # Make tools such as ntpq available in the system path.
-    environment.systemPackages = [ pkgs.ntp ];
+    environment.systemPackages = [ cfg.package ];
     services.timesyncd.enable = mkForce false;
 
     systemd.services.systemd-timedated.environment = { SYSTEMD_TIMEDATED_NTP_SERVICES = "ntpd.service"; };
@@ -124,8 +142,13 @@ in
             chown ${ntpUser} ${stateDir}
           '';
 
+        unitConfig = {
+            ConditionCapability = "CAP_SYS_TIME";
+            Conflicts = "systemd-timesyncd.service";
+        };
+
         serviceConfig = {
-          ExecStart = "@${ntp}/bin/ntpd ntpd -g ${ntpFlags}";
+          ExecStart = "@${cfg.package}/bin/ntpd ntpd -g ${ntpFlags}";
           Type = "forking";
         };
       };
