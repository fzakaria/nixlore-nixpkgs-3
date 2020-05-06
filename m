From: "Daniel Goertzen" <daniel.goertzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delay startup of dhcpcd until after mac addresses set
Date: Wed, 06 May 2020 16:44:42 +0000
Message-ID: <87116.patch.b64102642598@nixpkgs.nixlore.dev>
In-Reply-To: <87116@nixpkgs.nixlore.dev>
References: <87116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87116/commits/b641026425981d09d8e76a2141fad25b29d6d7b6
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixes issue #74471 (dhcpcd is started before mac addresses are set)
---
 nixos/modules/tasks/network-interfaces-scripted.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index 9720d90217c6..fb974d90806c 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -242,11 +242,14 @@ let
           deviceDependency = if (config.boot.isContainer || i.name == "lo")
             then []
             else [ (subsystemDevice i.name) ];
+          dhcpDependency = if i.macAddress == null
+            then []
+            else [ "dhcpcd.service" ];
         in
         nameValuePair "network-link-${i.name}"
         { description = "Link configuration of ${i.name}";
           wantedBy = [ "network-interfaces.target" ];
-          before = [ "network-interfaces.target" ];
+          before = [ "network-interfaces.target" ] ++ dhcpDependency;
           bindsTo = deviceDependency;
           after = [ "network-pre.target" ] ++ deviceDependency;
           path = [ pkgs.iproute ];
