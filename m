From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] nixos/systemd: guard features behind systemd build options
Date: Thu, 24 Dec 2026 09:06:54 +0000
Message-ID: <606823.patch.57ee9026db62@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/57ee9026db62084db17532885ac3f5eedaa58293
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090654.JEIjlGoSKgHC_xbZc1p4lh_-ojwy6OlZvWevKeaHQFc@z>

Only add the `mymachines` nss when systemd is built `withMachined`.
Same with the kernel module loading services and `withKmod`.
---
 nixos/modules/system/boot/systemd.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 621f1377f7af..8f85e2fec33d 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -78,10 +78,13 @@ let
     "bluetooth.target"
     "printer.target"
     "smartcard.target"
-
+  ]
+  ++ optionals cfg.package.withKmod [
     # Kernel module loading.
     "systemd-modules-load.service"
     "kmod-static-nodes.service"
+  ]
+  ++ [
     "modprobe@.service"
 
     # Filesystems.
@@ -613,7 +616,7 @@ in
     system.nssDatabases = {
       hosts = (
         mkMerge [
-          (mkOrder 400 [ "mymachines" ]) # 400 to ensure it comes before resolve (which is 501)
+          (mkIf cfg.package.withMachined (mkOrder 400 [ "mymachines" ])) # 400 to ensure it comes before resolve (which is 501)
           (mkOrder 999 [ "myhostname" ]) # after files (which is 998), but before regular nss modules
         ]
       );
