From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/55] vms module: wait for socket creation before binding socat to it
Date: Sat, 10 Feb 2018 22:15:20 +0000
Message-ID: <34823.patch.f85d8b4742af@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/f85d8b4742afde5a17c6c29001384a11bdc4bce4
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index b441487aa689..4387856ac413 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -67,6 +67,7 @@ let
         default = 1024;
         description = "Amount of RAM (in MiB) allocated to this VM.";
       };
+      # TODO: add number of VCPUs
 
       config = mkOption {
         description =
@@ -213,7 +214,7 @@ let
         else
           touch "$npath"
         fi
-        # TODO: switch from spamming bind-mounts to some FUSE-based "filesystem firewall"?
+        # TODO: switch from spamming bind-mounts to mirroring directory hierarchy and hardlinking
         ${pkgs.busybox}/bin/mount --bind "$path" "$npath"
       done
 
@@ -331,6 +332,8 @@ in
         description = "Console for VM '${name}'";
         script =
           ''
+            # Wait for socket creation
+            sleep 1
             exec ${pkgs.socat}/bin/socat \
                 PTY,link="${cfg.consolePath}/${name}/screen" \
                 "${cfg.consolePath}/${name}/socket.unix"
