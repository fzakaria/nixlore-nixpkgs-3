From: "Petr Kracik" <petrkr@petrkr.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Luksroot: initial TREZOR support
Date: Thu, 02 May 2019 15:33:02 +0000
Message-ID: <60774.patch.29467c850106@nixpkgs.nixlore.dev>
In-Reply-To: <60774@nixpkgs.nixlore.dev>
References: <60774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60774/commits/29467c850106f82c585b917b74de7420f066e86f
X-GitHub-Login: petrkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 111 ++++++++++++++++++++++++-
 1 file changed, 110 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 9dcb683eff43..56e53584e028 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -103,6 +103,34 @@ let
         fi
         return 0
     }
+
+    ${optionalString luks.trezorSupport ''
+    wait_trezor() {
+        local secs="''${1:-10}"
+        cat /sys/bus/usb/devices/*/idVendor |grep -q "534c\|1209"
+        if [ $? != 0 ]; then
+            echo -n "Waiting $secs seconds for TREZOR to appear..."
+            local success=false
+            for try in $(seq $secs); do
+                echo -n .
+                sleep 1
+                cat /sys/bus/usb/devices/*/idVendor |grep -q "534c\|1209"
+                if [ $? == 0 ]; then
+                    success=true
+                    break
+                fi
+            done
+            if [ $success == true ]; then
+                echo " success";
+                return 0
+            else
+                echo " failure";
+                return 1
+            fi
+        fi
+        return 0
+    }
+    ''}
   '';
 
   preCommands = ''
@@ -139,7 +167,7 @@ let
     umount /crypt-ramfs 2>/dev/null
   '';
 
-  openCommand = name': { name, device, header, keyFile, keyFileSize, keyFileOffset, allowDiscards, yubikey, gpgCard, fallbackToPassword, ... }: assert name' == name;
+  openCommand = name': { name, device, header, keyFile, keyFileSize, keyFileOffset, allowDiscards, trezor, yubikey, gpgCard, fallbackToPassword, ... }: assert name' == name;
   let
     csopen   = "cryptsetup luksOpen ${device} ${name} ${optionalString allowDiscards "--allow-discards"} ${optionalString (header != null) "--header=${header}"}";
     cschange = "cryptsetup luksChangeKey ${device} ${optionalString (header != null) "--header=${header}"}";
@@ -387,8 +415,51 @@ let
     }
     ''}
 
+    ${optionalString luks.trezorSupport ''
+    trezor_pass() {
+      ${pkgs.trezorencrypt}/bin/trezorencrypt -e -Ho -k "Unlock root"
+      return $?
+    }
+
+    do_open_trezor() {
+      local passphrase
+      while true; do
+          echo "Trying open ${device} by TREZOR"
+          # Get passphrase from trezor
+          passphrase=$(trezor_pass)
+          if [ $? -ne 0 ]
+          then
+            return 1
+          fi
+          echo -n "Trying open ${device} by TREZOR..."
+          echo -n "$passphrase" | ${csopen} --key-file=-
+          if [ $? == 0 ]; then
+              echo " success"
+              break
+          else
+              echo " failure"
+          fi
+      done
+    }
+
+    open_trezor() {
+      if wait_trezor ${toString trezor.waitTime}; then
+          export TREZOR_CIPHER_VALUE='${trezor.cipher}'
+          if ! do_open_trezor; then
+              echo "Failed open by TREZOR, falling back to password"
+              open_normally
+          fi
+        else
+            echo "No TREZOR device found, falling back to password"
+            open_normally
+        fi
+    }
+    ''}
+
     ${if (luks.yubikeySupport && (yubikey != null)) || (luks.gpgSupport && (gpgCard != null)) then ''
     open_with_hardware
+    '' else if luks.trezorSupport then ''
+    open_trezor
     '' else ''
     open_normally
     ''}
@@ -604,6 +675,30 @@ in
             });
           };
 
+          trezor = mkOption {
+            default = null;
+            description = ''
+              The options to use for this LUKS device in trezorencrypt.
+              If null (the default), trezor will be disabled for this device.
+            '';
+
+            type = with types; nullOr (submodule {
+              options = {
+                cipher = mkOption {
+                  default = "Super unlock my hard drive pass static text by Trezor, Yay! Rulez!";
+                  type = types.str;
+                  description = "Key which will be encrypted by trezor. Must be same as key when LUKS was created.";
+                };
+
+                waitTime = mkOption {
+                  default = 10;
+                  type = types.int;
+                  description = "Time in seconds to wait for the TREZOR.";
+                };
+              };
+            });
+          };
+
           yubikey = mkOption {
             default = null;
             description = ''
@@ -702,6 +797,14 @@ in
             and a Yubikey to work with this feature.
           '';
     };
+
+    boot.initrd.luks.trezorSupport = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+            Enables support for authenticating with a TREZOR on LUKS devices.
+          '';
+    };
   };
 
   config = mkIf (luks.devices != {} || luks.forceLuksSupportInInitrd) {
@@ -765,6 +868,12 @@ in
           ) (attrValues luks.devices)
         }
       ''}
+
+      ${optionalString luks.trezorSupport ''
+        echo "Copying helper for TREZOR"
+        copy_bin_and_libs ${pkgs.trezorencrypt}/bin/trezorencrypt
+        copy_bin_and_libs ${pkgs.trezorencrypt}/bin/trezor-askpass
+      ''}
     '';
 
     boot.initrd.extraUtilsCommandsTest = ''
