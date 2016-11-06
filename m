From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grsecurity: option to disable or loosen reverse packet filtering
Date: Sun, 06 Nov 2016 05:20:07 +0000
Message-ID: <20204.patch.19f68b5fb7b1@nixpkgs.nixlore.dev>
In-Reply-To: <20204@nixpkgs.nixlore.dev>
References: <20204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20204/commits/19f68b5fb7b1ed7563da1581cd7ec2d0f66ac425
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/grsecurity.nix | 56 ++++++++++++++++++---------
 1 file changed, 38 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index 53c2ace784ef..a551ea796e83 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -41,7 +41,19 @@ in
         configuration until the next reboot.
       '';
     };
-
+    
+    networking = {
+      forceReversePathFiltering = mkOption {
+        type = types.enum ["strict" "loose" "not-forced"];
+        example = "not-forced";
+        default = "strict";
+        description = ''
+          Whether to forcibly enable reverse packet filtering on all network interfaces.
+          Some services, such as cjdns, depend on receiving packets with altered sender addresses.
+        '';
+      };
+    };
+    
     disableEfiRuntimeServices = mkOption {
       type = types.bool;
       example = false;
@@ -117,23 +129,31 @@ in
     };
 
     # Configure system tunables
-    boot.kernel.sysctl = {
-      # Read-only under grsecurity
-      "kernel.kptr_restrict" = mkForce null;
-    } // optionalAttrs config.nix.useSandbox {
-      # chroot(2) restrictions that conflict with sandboxed Nix builds
-      "kernel.grsecurity.chroot_caps" = mkForce 0;
-      "kernel.grsecurity.chroot_deny_chroot" = mkForce 0;
-      "kernel.grsecurity.chroot_deny_mount" = mkForce 0;
-      "kernel.grsecurity.chroot_deny_pivot" = mkForce 0;
-      "kernel.grsecurity.chroot_deny_chmod" = mkForce 0;
-    } // optionalAttrs containerSupportRequired {
-      # chroot(2) restrictions that conflict with NixOS lightweight containers
-      "kernel.grsecurity.chroot_deny_chmod" = mkForce 0;
-      "kernel.grsecurity.chroot_deny_mount" = mkForce 0;
-      "kernel.grsecurity.chroot_restrict_nice" = mkForce 0;
-      "kernel.grsecurity.chroot_caps" = mkForce 0;
-    };
+    boot.kernel.sysctl =
+      let convertRPToInt = value: if value == "strict" then 1
+        else if value == "loose" then 2 
+        else if value == "not-forced" then 0 
+        else throw "Unknown global reverse path filter type ${value}!"; 
+      in
+      {
+        # Read-only under grsecurity
+        "kernel.kptr_restrict" = mkForce null;
+        "net.ipv4.conf.all.rp_filter" = mkForce (convertRPToInt cfg.networking.forceReversePathFiltering);
+      } // optionalAttrs config.nix.useSandbox {
+        # chroot(2) restrictions that conflict with sandboxed Nix builds
+        "kernel.grsecurity.chroot_caps" = mkForce 0;
+        "kernel.grsecurity.chroot_deny_chroot" = mkForce 0;
+        "kernel.grsecurity.chroot_deny_mount" = mkForce 0;
+        "kernel.grsecurity.chroot_deny_pivot" = mkForce 0;
+        "kernel.grsecurity.chroot_deny_chmod" = mkForce 0;
+      } // optionalAttrs containerSupportRequired {
+        # chroot(2) restrictions that conflict with NixOS lightweight containers
+        "kernel.grsecurity.chroot_deny_chmod" = mkForce 0;
+        "kernel.grsecurity.chroot_deny_mount" = mkForce 0;
+        "kernel.grsecurity.chroot_restrict_nice" = mkForce 0;
+        "kernel.grsecurity.chroot_caps" = mkForce 0;
+      };
+    
 
     assertions = [
       { assertion = !zfsNeededForBoot;
