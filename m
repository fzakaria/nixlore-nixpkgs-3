From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip
Date: Mon, 09 Sep 2019 07:41:06 +0000
Message-ID: <68343.patch.21bfc3cae0e7@nixpkgs.nixlore.dev>
In-Reply-To: <68343@nixpkgs.nixlore.dev>
References: <68343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68343/commits/21bfc3cae0e74293cfc81064d0d3d67f0f303c79
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/podman.nix | 43 ++++++++++++++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
index 175b80ed488d..1a55fff506a7 100644
--- a/nixos/modules/programs/podman.nix
+++ b/nixos/modules/programs/podman.nix
@@ -87,11 +87,52 @@ in {
 
   config = lib.mkIf cfg.enable {
     environment = {
+      etc."containers/libpod.conf".text = ''
+        cgroup_manager = "systemd"
+        cni_config_dir = "/etc/cni/net.d/"
+        cni_default_network = "podman"
+        cni_plugin_dir = ["${pkgs.cni-plugins}/bin/"]
+        conmon_path = ["${pkgs.conmon}/bin/conmon"]
+        image_default_transport = "docker://"
+        runtime = "${pkgs.crun}/bin/crun"
+        runtimes = ["${pkgs.crun}/bin/crun", "${pkgs.runc}/bin/runc"]
+        # pause
+        pause_image = "k8s.gcr.io/pause:3.1"
+        pause_command = "/pause"
+      '';
+      etc."cni/net.d/87-podman-bridge.conflist".text = (builtins.toJSON {
+        cniVersion = "0.3.0";
+        name = "podman";
+        plugins = [
+          {
+            type = "bridge";
+            bridge = "cni0";
+            isGateway = true;
+            ipMasq = true;
+            ipam = {
+              type = "host-local";
+              subnet = "10.88.0.0/16";
+              routes = [
+                { dst = "0.0.0.0/0"; }
+              ];
+            };
+          }
+          {
+            type = "portmap";
+            capabilities = {
+              portMappings = true;
+            };
+          }
+        ];
+      });
       etc."containers/registries.conf".text = registriesConf;
       etc."containers/policy.json".text = builtins.toJSON cfg.policy;
 
       systemPackages = lib.mkIf cfg.installSystemWide
-        (with pkgs; [ buildah fuse-overlayfs podman runc slirp4netns ]);
+      (with pkgs; [
+        buildah conmon crun fuse-overlayfs podman runc slirp4netns
+        iptables
+      ]);
     };
   };
 }
