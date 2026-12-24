From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] nixos/containers: assert systemd build options
Date: Thu, 24 Dec 2026 09:06:52 +0000
Message-ID: <606823.patch.3faabb0c9fbb@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/3faabb0c9fbb1fe95b739e0aa421102ef165b61e
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090652.VIgV-j7mdNXQwiB1iEsrxXOG4tM1ZkeK_UM-kQcFIqQ@z>

NixOS containers use systemd-nspawn and machinectl, so assert that the
system's systemd package was built with those features.
---
 nixos/modules/virtualisation/nixos-containers.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 38ad97bba12e..ac3d6c0e669e 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -1074,6 +1074,12 @@ in
         };
       in
       {
+        assertions = [
+          {
+            assertion = config.systemd.package.withNspawn && config.systemd.package.withMachined;
+            message = "boot.enableContainers requires systemd.package to be built with withNspawn and withMachined.";
+          }
+        ];
         warnings = (
           optional
             (config.virtualisation.containers.enable && versionOlder config.system.stateVersion "22.05")
