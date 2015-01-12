From: "mokasin" <mokasin@posteo.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add auto-start option to containers.
Date: Mon, 12 Jan 2015 17:17:40 +0000
Message-ID: <5729.patch.dd6dfde57554@nixpkgs.nixlore.dev>
In-Reply-To: <5729@nixpkgs.nixlore.dev>
References: <5729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5729/commits/dd6dfde5755469a2ba0cfe87f3d4854287054f5b
X-GitHub-Login: mokasin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 994a00fb028f..3b7f3e248d5a 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -111,6 +111,13 @@ in
               '';
             };
 
+            autoStart = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Wether the container is automatically started at boot-time.
+              '';
+            };
           };
 
           config = mkMerge
@@ -305,6 +312,9 @@ in
                 LOCAL_ADDRESS=${cfg.localAddress}
               ''}
             ''}
+           ${optionalString cfg.autoStart ''
+             AUTO_START=1
+           ''}
           '';
       }) config.containers;
 
