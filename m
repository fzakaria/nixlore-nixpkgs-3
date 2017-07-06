From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <balazs.lengyel@tuwien.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix #23912
Date: Thu, 06 Jul 2017 20:56:03 +0000
Message-ID: <27189.patch.ce09887b3c04@nixpkgs.nixlore.dev>
In-Reply-To: <27189@nixpkgs.nixlore.dev>
References: <27189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27189/commits/ce09887b3c04a6eacddcaa5cb5a94fb59c479379
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 5bf5e2eb2ec5..427e862f7504 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -2,6 +2,14 @@
 
 with lib;
 
+let
+
+  conf = config.boot.tmpOnTmpfs;
+
+  size = if isString conf then "size=${conf}" else "";
+
+in
+
 {
 
   ###### interface
@@ -17,10 +25,11 @@ with lib;
     };
 
     boot.tmpOnTmpfs = mkOption {
-      type = types.bool;
+      type = with types; either bool string;
       default = false;
       description = ''
          Whether to mount a tmpfs on <filename>/tmp</filename> during boot.
+         Setting this to `true` is equivalent to 50% of available memory. For details about valid strings, see `man mount`.
       '';
     };
 
@@ -30,10 +39,15 @@ with lib;
 
   config = {
 
-    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";
+    systemd.mounts = mkIf (conf != false) [{
+      what = "tmpfs";
+      where = "/tmp";
+      type = "tmpfs";
+      options = concatStringsSep "," (lists.filter (x : x != "") [ "mode=1777" "strictatime" "nosuid" "nodev" size ]);
 
+    }];
     systemd.tmpfiles.rules = optional config.boot.cleanTmpDir "D! /tmp 1777 root root";
 
   };
 
-}
\ No newline at end of file
+}
