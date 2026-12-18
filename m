From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/matrix-alertmanager: fix rooms with multiple receivers
Date: Fri, 18 Dec 2026 01:47:26 +0000
Message-ID: <604026.patch.4a65677ad138@nixpkgs.nixlore.dev>
In-Reply-To: <604026@nixpkgs.nixlore.dev>
References: <604026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604026/commits/4a65677ad1381866f8cdca89492bddfb74501e65
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit:
- Fixes a bug that broke alerts when two or more receivers were
  specified. Specifying two receivers for a single room previously
  would result in MATRIX_ROOMS being set to:
  `first-receiver/second-receiver/!room_id:homeserver`, instead of
  `first-receiver/!room_id:homeserver|second-receiver/!room_id:homeserver`
  which is the correct one.
- Updates the module test to catch the previous failure.
- Adds an assertion to make it clear that receivers can only map to a
  single room.
- Starts the service after network-online and not network.target
- Fixes typos in the example rooms
---
 .../services/matrix/matrix-alertmanager.nix   | 23 +++++++++++++++----
 nixos/tests/matrix/matrix-alertmanager.nix    | 15 ++++++++++--
 2 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
index 3782d53a084d..f01ba3d9d8c3 100644
--- a/nixos/modules/services/matrix/matrix-alertmanager.nix
+++ b/nixos/modules/services/matrix/matrix-alertmanager.nix
@@ -6,8 +6,10 @@
 }:
 let
   cfg = config.services.matrix-alertmanager;
-  rooms = room: lib.concatStringsSep "/" (room.receivers ++ [ room.roomId ]);
-  concatenatedRooms = lib.concatStringsSep "|" (map rooms cfg.matrixRooms);
+  rooms = room: lib.concatMapStringsSep "|" (r: "${r}/${room.roomId}") room.receivers;
+  concatenatedRooms = lib.concatMapStringsSep "|" rooms (
+    lib.filter (r: r.receivers != [ ]) cfg.matrixRooms
+  );
 in
 {
   meta.maintainers = [ lib.maintainers.erethon ];
@@ -62,11 +64,11 @@ in
             "receiver1"
             "receiver2"
           ];
-          roomId = "!roomid@example.com";
+          roomId = "!roomid:example.com";
         }
         {
           receivers = [ "receiver3" ];
-          roomId = "!differentroomid@example.com";
+          roomId = "!differentroomid:example.com";
         }
       ];
     };
@@ -86,9 +88,20 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          let
+            all = lib.concatMap (r: r.receivers) cfg.matrixRooms;
+          in
+          lib.unique all == all;
+        message = "services.matrix-alertmanager.matrixRooms: each receiver can only be mapped to a single room.";
+      }
+    ];
     systemd.services.matrix-alertmanager = {
       description = "A bot to receive Alertmanager webhook events and forward them to chosen rooms.";
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         DynamicUser = true;
diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
index 4e5bac450da2..ced09dce7ad4 100644
--- a/nixos/tests/matrix/matrix-alertmanager.nix
+++ b/nixos/tests/matrix/matrix-alertmanager.nix
@@ -3,7 +3,7 @@ let
   secret-files = pkgs.runCommandLocal "secret-files" { } ''
     mkdir -p $out
     echo -n faketoken > $out/token.txt
-    echo -n wontbeused > $out/secret.txt
+    echo -n fakesecret > $out/secret.txt
   '';
 in
 {
@@ -101,7 +101,10 @@ in
           # placeholder.
           matrixRooms = [
             {
-              receivers = [ "matrix" ];
+              receivers = [
+                "first-receiver"
+                "second-receiver"
+              ];
               roomId = "!room_id:homeserver";
             }
           ];
@@ -128,5 +131,13 @@ in
       matrix_alertmanager.wait_for_unit("matrix-alertmanager.service")
       matrix_alertmanager.wait_until_succeeds("curl --fail -L http://localhost:3000/")
       matrix_alertmanager.wait_for_console_text("matrix-alertmanager initialized and ready")
+
+    with subtest("make sure receivers are mapped to rooms"):
+      for receiver in ["first-receiver", "second-receiver"]:
+        matrix_alertmanager.succeed(
+          "curl --fail -X POST -H 'Content-Type: application/json' "
+          f""" -d '{{"receiver": "{receiver}", "alerts": []}}' """
+          "'http://localhost:3000/alerts?secret=fakesecret'"
+        )
   '';
 }
