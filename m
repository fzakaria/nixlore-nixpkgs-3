From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: fix auto-start race condition on macvlans
Date: Sat, 26 Dec 2026 15:52:06 +0000
Message-ID: <607682.patch.8b7b00f3c4db@nixpkgs.nixlore.dev>
In-Reply-To: <607682@nixpkgs.nixlore.dev>
References: <607682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607682/commits/8b7b00f3c4db95ed16de0e681f6b713a244726d4
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 38ad97bba12e..3c34f7e538d5 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -1124,6 +1124,8 @@ in
                         ];
                       }
                     );
+
+                  interfaces = cfg.interfaces ++ map (mv: builtins.head (lib.splitString ":" mv)) cfg.macvlans;
                 in
                 recursiveUpdate unit {
                   preStart = preStartScript containerConfig;
@@ -1143,11 +1145,11 @@ in
                   wants = [
                     "network.target"
                   ]
-                  ++ (map (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device") cfg.interfaces);
+                  ++ (map (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device") interfaces);
                   after = [
                     "network.target"
                   ]
-                  ++ (map (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device") cfg.interfaces);
+                  ++ (map (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device") interfaces);
                   restartTriggers = [
                     containerConfig.path
                     config.environment.etc."${configurationDirectoryName}/${name}.conf".source
