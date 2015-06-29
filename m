From: "Marcin Falkiewicz" <avalatron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] allow using LUKS encrypted devices with detached header
Date: Mon, 29 Jun 2015 09:01:00 +0000
Message-ID: <8553.patch.b5f42da6abfd@nixpkgs.nixlore.dev>
In-Reply-To: <8553@nixpkgs.nixlore.dev>
References: <8553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8553/commits/b5f42da6abfd284dd9b4c4e9dcc0ac3ed344a782
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 3799e5d7ddb6..eb6e3cf001cf 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -5,7 +5,7 @@ with lib;
 let
   luks = config.boot.initrd.luks;
 
-  openCommand = { name, device, keyFile, keyFileSize, allowDiscards, yubikey, ... }: ''
+  openCommand = { name, device, header, keyFile, keyFileSize, allowDiscards, yubikey, ... }: ''
     # Wait for luksRoot to appear, e.g. if on a usb drive.
     # XXX: copied and adapted from stage-1-init.sh - should be
     # available as a function.
@@ -19,6 +19,18 @@ let
         echo "ok"
     fi
 
+    ${optionalString (header != null) ''
+    if ! test -e ${header}; then
+        echo -n "waiting 10 seconds for header ${header} to appear..."
+        for try in $(seq 10); do
+            sleep 1
+            if test -e ${header}; then break; fi
+            echo -n .
+        done
+        echo "ok"
+    fi
+    ''}
+
     ${optionalString (keyFile != null) ''
     if ! test -e ${keyFile}; then
         echo -n "waiting 10 seconds for key file ${keyFile} to appear..."
@@ -33,6 +45,7 @@ let
 
     open_normally() {
         cryptsetup luksOpen ${device} ${name} ${optionalString allowDiscards "--allow-discards"} \
+          ${optionalString (header != null) "--header=${header}"} \
           ${optionalString (keyFile != null) "--key-file=${keyFile} ${optionalString (keyFileSize != null) "--keyfile-size=${toString keyFileSize}"}"}
     }
 
@@ -251,6 +264,16 @@ in
           description = "Path of the underlying block device.";
         };
 
+        header = mkOption {
+          default = null;
+          example = "/root/header.img";
+          type = types.nullOr types.string;
+          description = ''
+            The name of the file or block device that
+            should be used as header for the encrypted device.
+          '';
+        };
+
         keyFile = mkOption {
           default = null;
           example = "/dev/sdb1";
