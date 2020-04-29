From: "Sascha Grunert" <sgrunert@suse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cri-o: update module configuration
Date: Wed, 29 Apr 2020 07:23:37 +0000
Message-ID: <86290.patch.80a909eb5cc4@nixpkgs.nixlore.dev>
In-Reply-To: <86290@nixpkgs.nixlore.dev>
References: <86290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86290/commits/80a909eb5cc40ffd9dcc6ef9de100d795404c864
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update the default pause image
- Set the cgroup manager to systemd
- Enable `manage_ns_lifecycle` instead of the deprecated
  `manage_network_ns_lifecycle` option

Signed-off-by: Sascha Grunert <sgrunert@suse.com>
---
 nixos/modules/virtualisation/cri-o.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
index 89ba9c3c6636..777819c695b0 100644
--- a/nixos/modules/virtualisation/cri-o.nix
+++ b/nixos/modules/virtualisation/cri-o.nix
@@ -31,7 +31,7 @@ in
 
     pauseImage = mkOption {
       type = types.str;
-      default = "k8s.gcr.io/pause:3.1";
+      default = "k8s.gcr.io/pause:3.2";
       description = "Pause image for pod sandboxes to be used";
     };
 
@@ -62,8 +62,9 @@ in
 
       [crio.runtime]
       conmon = "${pkgs.conmon}/bin/conmon"
+      cgroup_manager = "systemd"
       log_level = "${cfg.logLevel}"
-      manage_network_ns_lifecycle = true
+      manage_ns_lifecycle = true
     '';
 
     environment.etc."cni/net.d/20-cri-o-bridge.conf".text = ''
