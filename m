From: "Arnold Krille" <arnold@arnoldarts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] WIP: veth-pairs add dependencies for containers
Date: Sun, 21 Feb 2016 17:42:17 +0000
Message-ID: <13181.patch.0c427cc95bc5@nixpkgs.nixlore.dev>
In-Reply-To: <13181@nixpkgs.nixlore.dev>
References: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181/commits/0c427cc95bc5f439a4f8427cdc5780a05d4650e7
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index c4c65afab84a..682a3c6f9548 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -335,7 +335,13 @@ in
           ({
             description = "Veth Pair ${n}";
             wantedBy = [ "network.target" (subsystemDevice n) ];
-            after = [ "network-pre.target" ];
+            after = [ "network-pre.target" ] ++ mapAttrsToList (name: container:
+              "container@${name}.service"
+            ) (
+              filterAttrs (name: container:
+                any (i: i == n) container.interfaces
+              ) config.containers
+            );
             before = [ "network-interfaces.target" (subsystemDevice n) ];
             serviceConfig.type = "oneshot";
             serviceConfig.RemainAfterExit = true;
