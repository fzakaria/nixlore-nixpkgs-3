From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Try to get the dependencies for containers->veth-pairs to work
Date: Sun, 21 Feb 2016 17:42:19 +0000
Message-ID: <13181.patch.ccce2ac7f32c@nixpkgs.nixlore.dev>
In-Reply-To: <13181@nixpkgs.nixlore.dev>
References: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181/commits/ccce2ac7f32c4b6a17b2f3f46a29c3e17035ef78
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this doesn't (yet) restart the veth-pairs on the second start of the
container.
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 13 ++++++++-----
 nixos/modules/tasks/network-interfaces.nix          |  2 +-
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 682a3c6f9548..835cd522a632 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -110,7 +110,7 @@ in
           { description = "Address configuration of ${i.name}";
             wantedBy = [ "network-interfaces.target" ];
             before = [ "network-interfaces.target" ];
-            bindsTo = [ (subsystemDevice i.name) ];
+            bindsTo = if config.boot.isContainer then [] else [ (subsystemDevice i.name) ];
             after = [ (subsystemDevice i.name) "network-pre.target" ];
             serviceConfig.Type = "oneshot";
             serviceConfig.RemainAfterExit = true;
@@ -335,14 +335,15 @@ in
           ({
             description = "Veth Pair ${n}";
             wantedBy = [ "network.target" (subsystemDevice n) ];
-            after = [ "network-pre.target" ] ++ mapAttrsToList (name: container:
+            after = [ "network-pre.target" ];
+            before = [ "network-interfaces.target" (subsystemDevice n) ];
+            requiredBy = mapAttrsToList (name: container:
               "container@${name}.service"
             ) (
               filterAttrs (name: container:
-                any (i: i == n) container.interfaces
+                any (i: i == v.peername) container.interfaces
               ) config.containers
             );
-            before = [ "network-interfaces.target" (subsystemDevice n) ];
             serviceConfig.type = "oneshot";
             serviceConfig.RemainAfterExit = true;
             path = [ pkgs.iproute ];
@@ -352,9 +353,11 @@ in
               ip link add name "${n}" type veth peer name "${v.peername}"
               ip link set "${n}" up
               ip link set "${v.peername}" up
+              ip link show "${n}"
             '';
             postStop = ''
-              ip link delete "${n}"
+              # ignore if the device is already gone
+              ip link show "${n}" >/dev/null 2>&1 && ip link delete "${n}" || exit 0
             '';
           });
 
diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 30191359a944..d3de71d66925 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -770,7 +770,7 @@ in
       { description = "Link configuration of ${i.name}";
         wantedBy = [ "network-interfaces.target" ];
         before = [ "network-interfaces.target" ];
-        bindsTo = [ (subsystemDevice i.name) ];
+        bindsTo = if config.boot.isContainer then [] else [ (subsystemDevice i.name) ];
         after = [ (subsystemDevice i.name) "network-pre.target" ];
         path = [ pkgs.iproute ];
         serviceConfig = {
