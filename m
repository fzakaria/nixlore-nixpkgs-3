From: "Christian Kampka" <christian@kampka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containers module: Add readOnly and tmpfs options
Date: Sat, 19 Nov 2016 09:18:23 +0000
Message-ID: <20544.patch.7e4fa1a1c193@nixpkgs.nixlore.dev>
In-Reply-To: <20544@nixpkgs.nixlore.dev>
References: <20544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20544/commits/7e4fa1a1c193f0d694c54a0fc3b7535d8ee2946b
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The added options to containers allow nixos-containers be described
with:

 - readOnly: Mounts the root file system of the container as read-only.
 - tmpfs: allows one or more directories to be mounted as a read-only
          file system.

This makes it convenient to run volatile containers that do not retain
state.
---
 nixos/modules/virtualisation/containers.nix | 23 +++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index aa28a25be7ac..04655d8c5f42 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -129,9 +129,13 @@ let
         --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
         --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
         --setenv PATH="$PATH" \
+        ${optionalString (cfg.readOnly) ''--read-only''} \
         ${if cfg.additionalCapabilities != null then
           ''--capability="${concatStringsSep " " cfg.additionalCapabilities}"'' else ""
         } \
+        ${if cfg.tmpfs != null && cfg.tmpfs != [] then
+          ''--tmpfs="${concatStringsSep ":" cfg.tmpfs}"'' else ""
+        } \
         ${containerInit cfg} "''${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
     '';
 
@@ -367,6 +371,8 @@ let
       hostAddress6 = null;
       localAddress = null;
       localAddress6 = null;
+      readOnly = false;
+      tmpfs = null;
     };
 
 in
@@ -510,6 +516,23 @@ in
               '';
             };
 
+            readOnly = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Mount the root file system read-only for the container.
+              '';
+            };
+
+            tmpfs = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              example = [ "/var" ];
+              description = ''
+                Mount a tmpfs file system into the container.
+              '';
+            };
+
           } // networkOptions;
 
           config = mkMerge
