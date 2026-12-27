From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/networkd: assert systemd build options
Date: Sun, 27 Dec 2026 09:21:33 +0000
Message-ID: <607972.patch.c51adcaa6245@nixpkgs.nixlore.dev>
In-Reply-To: <607972@nixpkgs.nixlore.dev>
References: <607972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607972/commits/c51adcaa6245bfdccce05f6da1849feb07bac887
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index e3cedb7bb2ed..7626438faae2 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4358,6 +4358,20 @@ in
   };
 
   config = mkMerge [
+    {
+      assertions = [
+        {
+          assertion = config.systemd.network.enable -> config.systemd.package.withNetworkd;
+          message = "systemd.network.enable requires systemd.package to be built withNetworkd.";
+        }
+        {
+          assertion =
+            config.boot.initrd.enable && config.boot.initrd.systemd.network.enable
+            -> config.boot.initrd.systemd.package.withNetworkd;
+          message = "boot.initrd.systemd.network.enable requires config.boot.initrd.systemd.package to be built withNetworkd.";
+        }
+      ];
+    }
     stage2Config
     (mkIf config.boot.initrd.enable {
       boot.initrd = stage1Config;
