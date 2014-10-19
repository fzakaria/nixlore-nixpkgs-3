From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Sun, 19 Oct 2014 15:22:41 +0000
Message-ID: <4593.patch.6b61c8b1932e@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593/commits/6b61c8b1932e6efb78ad2cf72ea1e9ed4c5f401e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 33 ++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 5bf5e2eb2ec5..2c6daeba47e2 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -24,16 +24,47 @@ with lib;
       '';
     };
 
+    boot.tmpSize = mkOption {
+      default = "50%";
+      example = "512m";
+      type = types.str;
+      description = ''
+        Size limit for the /dev/shm tmpfs. Look at <command>mount(8)</command>, tmpfs size option,
+        for the accepted syntax.
+      '';
+    };
+
   };
 
   ###### implementation
 
   config = {
 
-    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";
+    systemd.mounts = mkIf config.boot.tmpOnTmpfs [
+      { description = "Temporary Directory";
+        unitConfig =
+          { Documentation = "http://www.freedesktop.org/wiki/Software/systemd/APIFileSystems";
+            DefaultDependencies = "no";
+          };
+        conflicts = [ "umount.target" ];
+        before = [ "local-fs.target" "umount.target" ];
+        wantedBy = [ "local-fs.target" ];
+
+        what = "tmpfs";
+        where = "/tmp";
+        type = "tmpfs";
+        options = "mode=1777,strictatime,size=${config.boot.tmpSize}";
+      }
+    ];
 
     systemd.tmpfiles.rules = optional config.boot.cleanTmpDir "D! /tmp 1777 root root";
 
+    assertions = [
+      { assertion = !(config.boot.tmpOnTmpfs && config.boot.cleanTmpDir);
+        message = "Both boot.tmpOnTmpfs and boot.cleanTmpDir enabled.";
+      }
+    ];
+
   };
 
 }
\ No newline at end of file
