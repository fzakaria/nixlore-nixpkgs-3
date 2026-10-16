From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] nixos/bulwark: harden service & fix CAP_NET_BIND_SERVICE incompatibility with PrivateUsers
Date: Fri, 16 Oct 2026 17:47:16 +0000
Message-ID: <574920.patch.4acf2eae9215@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/4acf2eae9215e40ec5b6083e41f2f423d82406d8
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 027a41713e61..b4a13a63ac03 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -35,6 +35,7 @@ let
     ;
 
   cfg = config.services.bulwark;
+
   format = pkgs.formats.json { };
 
   flattenAttrSet =
@@ -643,12 +644,6 @@ in
       }
     ];
 
-    users.users.bulwark = {
-      isSystemUser = true;
-      group = "bulwark";
-    };
-    users.groups.bulwark = { };
-
     systemd.services.bulwark = {
       description = "bulwark service";
       wantedBy = [ "multi-user.target" ];
@@ -660,8 +655,6 @@ in
       ];
       serviceConfig = {
         ExecStart = lib.getExe cfg.package;
-        User = "bulwark";
-        Group = "bulwark";
         DynamicUser = true;
 
         AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
@@ -670,15 +663,14 @@ in
           "/nix/store"
         ];
         CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        DevicePolicy = "closed";
         LockPersonality = true;
-        NoNewPrivileges = true;
-        PrivateUsers = true;
+        MemoryDenyWriteExecute = false; # Does not work with node
+        PrivateDevices = true;
+        PrivateUsers = false; # Incompatible with CAP_NET_BIND_SERVICE
         PrivateMounts = true;
         PrivateTmp = true;
-        PrivateDevices = true;
-        DevicePolicy = "closed";
         ProcSubset = "pid";
-        ProtectSystem = "strict";
         ProtectClock = true;
         ProtectHome = true;
         ProtectHostname = true;
@@ -689,7 +681,6 @@ in
         ProtectProc = "invisible";
         RemoveIPC = true;
         RestrictAddressFamilies = [
-          "AF_UNIX"
           "AF_INET"
           "AF_INET6"
         ];
@@ -699,6 +690,8 @@ in
         SystemCallArchitectures = "native";
         SystemCallFilter = [
           "@system-service"
+          "~@privileged"
+          "~@resources"
         ];
       };
 
