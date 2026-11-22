From: "Daaboulex" <39669593+Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] nixos/ananicy: remove the python ananicy leftovers
Date: Sun, 22 Nov 2026 08:01:39 +0000
Message-ID: <591631.patch.1ca7030765ec@nixpkgs.nixlore.dev>
In-Reply-To: <591631@nixpkgs.nixlore.dev>
References: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631/commits/1ca7030765ec1c3ef53aa38568a6460ac11b6b1f
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the python implementation gone, the package check that picked the
unit name and the default settings always chose ananicy-cpp. Use the
ananicy-cpp unit and defaults directly.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/ananicy.nix | 26 ++++++-------------------
 1 file changed, 6 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/misc/ananicy.nix b/nixos/modules/services/misc/ananicy.nix
index 0909f582d146..1a676228f56f 100644
--- a/nixos/modules/services/misc/ananicy.nix
+++ b/nixos/modules/services/misc/ananicy.nix
@@ -17,8 +17,6 @@ let
   extraCgroups = pkgs.writeText "extraCgroups" (
     lib.concatMapStringsSep "\n" (l: builtins.toJSON l) cfg.extraCgroups
   );
-  servicename =
-    if ((lib.getName cfg.package) == (lib.getName pkgs.ananicy-cpp)) then "ananicy-cpp" else "ananicy";
 in
 {
   options.services.ananicy = {
@@ -131,7 +129,6 @@ in
           '';
     };
 
-    # ananicy and ananicy-cpp have different default settings
     services.ananicy.settings =
       let
         mkOD = lib.mkOptionDefault;
@@ -146,26 +143,15 @@ in
         apply_sched = mkOD true;
         apply_oom_score_adj = mkOD true;
         apply_cgroup = mkOD true;
-      }
-      // (
-        if servicename == "ananicy-cpp" then
-          {
-            # https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/master/src/config.cpp#L12
-            loglevel = mkOD "warn"; # default is info but its spammy
-            cgroup_realtime_workaround = mkOD true;
-            log_applied_rule = mkOD false;
-          }
-        else
-          {
-            # https://github.com/Nefelim4ag/Ananicy/blob/master/ananicy.d/ananicy.conf
-            check_disks_schedulers = mkOD true;
-            check_freq = mkOD 5;
-          }
-      );
+        # https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/master/src/config.cpp#L12
+        loglevel = mkOD "warn"; # default is info but its spammy
+        cgroup_realtime_workaround = mkOD true;
+        log_applied_rule = mkOD false;
+      };
 
     systemd = {
       packages = [ cfg.package ];
-      services."${servicename}" = {
+      services.ananicy-cpp = {
         wantedBy = [ "default.target" ];
         serviceConfig.Delegate = "yes";
       };
