From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tmp: allow customizing tmpfs options
Date: Sun, 01 Mar 2026 02:51:18 +0000
Message-ID: <495404.patch.e3064ff42953@nixpkgs.nixlore.dev>
In-Reply-To: <495404@nixpkgs.nixlore.dev>
References: <495404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495404/commits/e3064ff42953065cd1c57a80e4d019a111ee9bf6
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 630cc9fbddc1..f7e491a608b2 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -61,6 +61,24 @@ in
         '';
       };
 
+      tmpfsOptions = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [
+          "strictatime"
+          "nosuid"
+          "nodev"
+        ];
+        example = [
+          "noatime"
+          "nosuid"
+          "nodev"
+          "noexec"
+        ];
+        description = ''
+          Extra options to use when mounting {file}`/tmp` as a tmpfs.
+        '';
+      };
+
       # These options are also shared with virtualisation/qemu-vm.nix
       tmpfsFinalOptions = lib.mkOption {
         type = lib.types.listOf lib.types.str;
@@ -77,13 +95,11 @@ in
   config = {
     boot.tmp.tmpfsFinalOptions = [
       "mode=1777"
-      "strictatime"
       "rw"
-      "nosuid"
-      "nodev"
       "size=${toString cfg.tmpfsSize}"
       "huge=${cfg.tmpfsHugeMemoryPages}"
-    ];
+    ]
+    ++ cfg.tmpfsOptions;
 
     systemd.mounts = lib.mkIf cfg.useTmpfs [
       {
