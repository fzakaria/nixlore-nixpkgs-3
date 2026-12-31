From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] nixos/networkd: assert systemd build options
Date: Thu, 31 Dec 2026 11:24:19 +0000
Message-ID: <609787.patch.19a17b787185@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/19a17b78718544e09888d93cdbd5623feb992f77
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112419.4q1XTttKjTQHSp4w1Yaa9_OnQ1AWpN3bUg0S_e58Aiw@z>

---
 nixos/modules/system/boot/networkd.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index e3cedb7bb2ed..00c1706c88b4 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4358,6 +4358,20 @@ in
   };
 
   config = mkMerge [
+    {
+      assertions = [
+        {
+          assertion = config.systemd.network.enable -> config.systemd.package.withNetworkd;
+          message = "systemd.network.enable requires systemd.package to be built with withNetworkd.";
+        }
+        {
+          assertion =
+            config.boot.initrd.enable && config.boot.initrd.systemd.network.enable
+            -> config.boot.initrd.systemd.package.withNetworkd;
+          message = "boot.initrd.systemd.network.enable requires config.boot.initrd.systemd.package to be built with withNetworkd.";
+        }
+      ];
+    }
     stage2Config
     (mkIf config.boot.initrd.enable {
       boot.initrd = stage1Config;
