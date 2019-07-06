From: "Ambroz Bizjak" <abizjak.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/luksroot: Add option to save passphrases.
Date: Sat, 06 Jul 2019 09:37:10 +0000
Message-ID: <64374.patch.212086d64679@nixpkgs.nixlore.dev>
In-Reply-To: <64374@nixpkgs.nixlore.dev>
References: <64374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64374/commits/212086d64679824a638fba4f3babb9eebb09c4dc
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index b5c8d5241a3d..225d908f186e 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -103,6 +103,29 @@ let
         fi
         return 0
     }
+
+    ${optionalString luks.savePassphrases ''
+      saved_passphrases_dir=/run/initrd-saved-passphrases
+
+      init_saved_passphrases_dir() {
+        if [ ! -e "$saved_passphrases_dir" ]; then
+          mkdir "$saved_passphrases_dir"
+          # A ramfs is used here to ensure that the passphrases never get
+          # swapped out. Do NOT remove the mount or replace with tmpfs!
+          mount -t ramfs none "$saved_passphrases_dir"
+          chmod 700 "$saved_passphrases_dir"
+        fi
+      }
+
+      save_passphrase() {
+        local name="$1"
+        local passphrase="$2"
+        local passphrase_file="$saved_passphrases_dir/$name"
+        init_saved_passphrases_dir
+        echo "Saving passphrase for $name to $passphrase_file"
+        echo -n "$passphrase" > "$passphrase_file"
+      }
+    ''}
   '';
 
   preCommands = ''
@@ -190,6 +213,9 @@ let
                 '' else ''
                   rm -f /crypt-ramfs/passphrase
                 ''}
+                ${optionalString luks.savePassphrases ''
+                  save_passphrase ${escapeShellArg "luks-${name}"} "$passphrase"
+                ''}
                 break
             else
                 echo " - failure"
@@ -474,6 +500,20 @@ in
       '';
     };
 
+    boot.initrd.luks.savePassphrases = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to save passphrases used to unlock LUKS devices to be
+        available after the initrd completes.
+
+        If enabled, than each passphrase used successfully to unlock a LUKS
+        device will be saved to file
+        <filename>/run/initrd-saved-passphrases/luks-NAME</filename>, where
+        <literal>NAME</literal> is the name of the LUKS device.
+      '';
+    };
+
     boot.initrd.luks.devices = mkOption {
       default = { };
       example = { "luksroot".device = "/dev/disk/by-uuid/430e9eff-d852-4f68-aa3b-2fa3599ebe08"; };
