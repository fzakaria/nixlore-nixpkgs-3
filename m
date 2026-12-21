From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/90] nixos/dm-verity: assert systemd build options
Date: Mon, 21 Dec 2026 11:51:16 +0000
Message-ID: <605470.patch.a7baff182a21@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/a7baff182a21d41b2c6c12fd30e5cf7d99afee61
X-GitHub-Login: GrimmTheShrimp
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
