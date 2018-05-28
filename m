From: "Nathaniel McCallum" <nathaniel@mccallum.life>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos.modules.tasks.swraid: add raid10 module to initrd
Date: Mon, 28 May 2018 20:40:08 +0000
Message-ID: <41186.patch.db643e5bb370@nixpkgs.nixlore.dev>
In-Reply-To: <41186@nixpkgs.nixlore.dev>
References: <41186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41186/commits/db643e5bb370ddb518220afc60c9ddaa6a069fc1
X-GitHub-Login: npmccallum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/swraid.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
index d6cb1c96ef46..1b142fb8fd36 100644
--- a/nixos/modules/tasks/swraid.nix
+++ b/nixos/modules/tasks/swraid.nix
@@ -6,7 +6,7 @@
 
   services.udev.packages = [ pkgs.mdadm ];
 
-  boot.initrd.availableKernelModules = [ "md_mod" "raid0" "raid1" "raid456" ];
+  boot.initrd.availableKernelModules = [ "md_mod" "raid0" "raid1" "raid10" "raid456" ];
 
   boot.initrd.extraUdevRulesCommands = ''
     cp -v ${pkgs.mdadm}/lib/udev/rules.d/*.rules $out/
