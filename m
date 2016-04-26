From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] Implement detection whether a reboot is needed for the nix store mount
Date: Tue, 26 Apr 2016 09:01:27 +0000
Message-ID: <14995.patch.9b81e1721a93@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/9b81e1721a9317dad028402e4fef9f9439106edf
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/flyingcircus/infrastructure/fcio/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
index 95948467f772..7d06449a7ba3 100644
--- a/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
+++ b/nixos/modules/flyingcircus/infrastructure/fcio/default.nix
@@ -29,6 +29,15 @@ in
   # the root.
   nix.readOnlyStore = false;
 
+  system.activationScripts.readOnlyStore =
+    if config.nix.readOnlyStore then ''
+      ${pkgs.utillinux}/bin/mount | grep "/nix/store" > /dev/null ||
+        echo "Want to activate nix.readOnlyStore=true" > /reboot
+    '' else ''
+      ${pkgs.utillinux}/bin/mount | grep "/nix/store" > /dev/null &&
+        echo "Want to activate nix.readOnlyStore=false" > /reboot || true
+    '';
+
   boot.blacklistedKernelModules = [ "bochs_drm" ];
   boot.initrd.supportedFilesystems = [ "xfs" ];
   boot.kernelParams = [
