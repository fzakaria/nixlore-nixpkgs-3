From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/systemd/dm-verity: add veritysetup slice
Date: Mon, 21 Dec 2026 01:33:38 +0000
Message-ID: <605302.patch.0bb69950b48b@nixpkgs.nixlore.dev>
In-Reply-To: <605302@nixpkgs.nixlore.dev>
References: <605302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605302/commits/0bb69950b48bdb4b7378cd00565eb745628360c7
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/dm-verity.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/dm-verity.nix b/nixos/modules/system/boot/systemd/dm-verity.nix
index 21715080c6bf..cd4ad2368cc4 100644
--- a/nixos/modules/system/boot/systemd/dm-verity.nix
+++ b/nixos/modules/system/boot/systemd/dm-verity.nix
@@ -34,6 +34,7 @@ in
           "veritysetup-pre.target"
           "veritysetup.target"
           "remote-veritysetup.target"
+          "system-systemd\\x2dveritysetup.slice"
         ];
 
         storePaths = [
@@ -42,6 +43,10 @@ in
         ];
       };
     };
+
+    systemd.additionalUpstreamSystemUnits = [
+      "system-systemd\\x2dveritysetup.slice"
+    ];
   };
 
   meta.maintainers = with lib.maintainers; [
