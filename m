From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/dm-verity: assert systemd build options
Date: Sun, 27 Dec 2026 09:21:31 +0000
Message-ID: <607972.patch.a7baff182a21@nixpkgs.nixlore.dev>
In-Reply-To: <607972@nixpkgs.nixlore.dev>
References: <607972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607972/commits/a7baff182a21d41b2c6c12fd30e5cf7d99afee61
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/dm-verity.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
index 21715080c6bf..6cb382638d74 100644
--- a/nixos/modules/system/boot/systemd/dm-verity.nix
+++ b/nixos/modules/system/boot/systemd/dm-verity.nix
@@ -18,6 +18,12 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.boot.initrd.systemd.package.withCryptsetup;
+        message = "boot.initrd.systemd.dmVerity.enable requires boot.initrd.systemd.package to be built with withCryptsetup.";
+      }
+    ];
     boot.initrd = {
       availableKernelModules = [
         "dm_mod"
