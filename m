From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos: misc plymouth support
Date: Fri, 03 Apr 2020 01:54:49 +0000
Message-ID: <84158.patch.173696f216fa@nixpkgs.nixlore.dev>
In-Reply-To: <84158@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158/commits/173696f216faa2d3b2504f527fd038c3668cb433
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix       | 54 ++++++++++++++------
 nixos/modules/system/boot/plymouth.nix       | 27 +++++++++-
 nixos/modules/tasks/filesystems/bcachefs.nix | 10 ++--
 nixos/modules/tasks/filesystems/zfs.nix      |  6 ++-
 4 files changed, 75 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 8dd2ea20519a..d95450fa4929 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -157,11 +157,12 @@ let
         local passphrase
 
         while true; do
-            echo -n "Passphrase for ${device}: "
+            # echo -n "Passphrase for ${device}: "
             passphrase=
             while true; do
                 if [ -e /crypt-ramfs/passphrase ]; then
-                    echo "reused"
+                    # echo "reused"
+                    _prompt --text "Passphrase for ${device}: reused"
                     passphrase=$(cat /crypt-ramfs/passphrase)
                     break
                 else
@@ -169,7 +170,9 @@ let
                     echo -n "${device}" > /crypt-ramfs/device
 
                     # and try reading it from /dev/console with a timeout
-                    IFS= read -t 1 -r passphrase
+                    # IFS= read -t 1 -r passphrase
+                    _prompt --text "Passphrase for ${device}"
+                    passphrase="$(_read)"
                     if [ -n "$passphrase" ]; then
                        ${if luks.reusePassphrases then ''
                          # remember it for the next device
@@ -182,10 +185,12 @@ let
                     fi
                 fi
             done
-            echo -n "Verifying passphrase for ${device}..."
+            # echo -n "Verifying passphrase for ${device}..."
+            _prompt --text "Verifying passphrase for ${device} ... "
             echo -n "$passphrase" | ${csopen} --key-file=-
             if [ $? == 0 ]; then
-                echo " - success"
+                # echo " - success"
+                _prompt --text "Verifying passphrase for ${device} ... success"
                 ${if luks.reusePassphrases then ''
                   # we don't rm here because we might reuse it for the next device
                 '' else ''
@@ -193,7 +198,8 @@ let
                 ''}
                 break
             else
-                echo " - failure"
+                # echo " - failure"
+                _prompt --text "Verifying passphrase for ${device} ... failure"
                 # ask for a different one
                 rm -f /crypt-ramfs/passphrase
             fi
@@ -249,13 +255,17 @@ let
         salt="$(cat /crypt-storage${yubikey.storage.path} | sed -n 1p | tr -d '\n')"
         iterations="$(cat /crypt-storage${yubikey.storage.path} | sed -n 2p | tr -d '\n')"
         challenge="$(echo -n $salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
+        _prompt --text "Awaiting Yubikey response ... "
         response="$(ykchalresp -${toString yubikey.slot} -x $challenge 2>/dev/null)"
+        _prompt --text "Awaiting Yubikey response ... ok"
 
         for try in $(seq 3); do
             ${optionalString yubikey.twoFactor ''
-            echo -n "Enter two-factor passphrase: "
-            read -r k_user
-            echo
+            # echo -n "Enter two-factor passphrase: "
+            _prompt --text "Enter two-factor passphrase"
+            # read -r k_user
+            k_user="$(_read)"
+            # echo
             ''}
 
             if [ ! -z "$k_user" ]; then
@@ -264,26 +274,35 @@ let
                 k_luks="$(echo | pbkdf2-sha512 ${toString yubikey.keyLength} $iterations $response | rbtohex)"
             fi
 
+            _prompt --text "Verifying passphrase for ${device} ... "
             echo -n "$k_luks" | hextorb | ${csopen} --key-file=-
 
             if [ $? == 0 ]; then
+                _prompt --text "Verifying passphrase for ${device} ... success"
                 opened=true
                 break
             else
+                # echo " - failure"
+                _prompt --text "Verifying passphrase for ${device} ... failure"
                 opened=false
-                echo "Authentication failed!"
+                # echo "Authentication failed!"
             fi
         done
 
-        [ "$opened" == false ] && die "Maximum authentication errors reached"
+        if [ "$opened" == false ]; then
+            _prompt --text "Maximum authentication errors reached, falling back to non-yubikey open procedure"
+            die "Maximum authentication errors reached"
+        fi
 
-        echo -n "Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)..."
+        # echo -n "Gathering entropy for new salt (please enter random keys to generate entropy if this blocks for long)..."
+        _prompt --text "Gathering entropy for new salt ... "
         for i in $(seq ${toString yubikey.saltLength}); do
             byte="$(dd if=/dev/random bs=1 count=1 2>/dev/null | rbtohex)";
             new_salt="$new_salt$byte";
-            echo -n .
+            # echo -n .
         done;
-        echo "ok"
+        # echo "ok"
+        _prompt --text "Gathering entropy for new salt ... ok"
 
         new_iterations="$iterations"
         ${optionalString (yubikey.iterationStep > 0) ''
@@ -292,7 +311,9 @@ let
 
         new_challenge="$(echo -n $new_salt | openssl-wrap dgst -binary -sha512 | rbtohex)"
 
+        _prompt --text "Awaiting Yubikey response ..."
         new_response="$(ykchalresp -${toString yubikey.slot} -x $new_challenge 2>/dev/null)"
+        _prompt --text "Awaiting Yubikey response ... ok"
 
         if [ ! -z "$k_user" ]; then
             new_k_luks="$(echo -n $k_user | pbkdf2-sha512 ${toString yubikey.keyLength} $new_iterations $new_response | rbtohex)"
@@ -301,12 +322,15 @@ let
         fi
 
         echo -n "$new_k_luks" | hextorb > /crypt-ramfs/new_key
+        _prompt --text "Attempting passphrase change for ${device} ..."
         echo -n "$k_luks" | hextorb | ${cschange} --key-file=- /crypt-ramfs/new_key
 
         if [ $? == 0 ]; then
+            _prompt --text "Attempting passphrase change for ${device} ... ok"
             echo -ne "$new_salt\n$new_iterations" > /crypt-storage${yubikey.storage.path}
         else
-            echo "Warning: Could not update LUKS key, current challenge persists!"
+            # echo "Warning: Could not update LUKS key, current challenge persists!"
+            _prompt --text "Warning: Failed to get Yubikey response, current challenge persists!"
         fi
 
         rm -f /crypt-ramfs/new_key
diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
index 27f11a4b62a6..64507050898c 100644
--- a/nixos/modules/system/boot/plymouth.nix
+++ b/nixos/modules/system/boot/plymouth.nix
@@ -29,6 +29,22 @@ let
     ${cfg.extraConfig}
   '';
 
+  commonFunctions = ''
+    if [ ! "$(type -t _read)" = "function" ]; then
+      _read() {
+        local pwd
+        pwd="$(plymouth ask-for-password "$@")"
+        printf "$pwd"
+      }
+    fi
+
+    if [ ! "$(type -t _prompt)" = "function" ]; then
+      _prompt() {
+        plymouth display-message "$@"
+      }
+    fi
+  '';
+
 in
 
 {
@@ -113,6 +129,9 @@ in
     systemd.services.systemd-ask-password-plymouth.wantedBy = ["multi-user.target"];
     systemd.paths.systemd-ask-password-plymouth.wantedBy = ["multi-user.target"];
 
+    # boot.initrd.kernelModules = [ "i915" ];
+    boot.initrd.availableKernelModules = [ "i915" ];
+
     boot.initrd.extraUtilsCommands = ''
       copy_bin_and_libs ${plymouth}/bin/plymouth
       copy_bin_and_libs ${plymouth}/bin/plymouthd
@@ -157,8 +176,10 @@ in
       sed -i '/loginctl/d' $out/71-seat.rules
     '';
 
-    # We use `mkAfter` to ensure that LUKS password prompt would be shown earlier than the splash screen.
-    boot.initrd.preLVMCommands = mkAfter ''
+    # mkBefore is 500 and we want it after console.earlySetup to prevent setfont error
+    boot.initrd.preLVMCommands = mkOrder 550 ''
+      ${commonFunctions}
+
       mkdir -p /etc/plymouth
       mkdir -p /run/plymouth
       ln -s ${configFile} /etc/plymouth/plymouthd.conf
@@ -172,6 +193,8 @@ in
       plymouth show-splash
     '';
 
+    boot.initrd.postDeviceCommands = mkBefore commonFunctions;
+
     boot.initrd.postMountCommands = ''
       plymouth update-root-fs --new-root-dir="$targetRoot"
 
diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 5fda24adb978..59211fe678b6 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -9,18 +9,20 @@ let
   commonFunctions = ''
     prompt() {
         local name="$1"
-        printf "enter passphrase for $name: "
+        # printf "enter passphrase for $name: "
+        _prompt --text "enter passphrase for $name"
     }
     tryUnlock() {
         local name="$1"
         local path="$2"
         if bcachefs unlock -c $path > /dev/null 2> /dev/null; then    # test for encryption
             prompt $name
-            until bcachefs unlock $path 2> /dev/null; do              # repeat until sucessfully unlocked
-                printf "unlocking failed!\n"
+            until _read | bcachefs unlock $path 2> /dev/null; do              # repeat until sucessfully unlocked
+                # printf "unlocking failed!\n"
                 prompt $name
             done
-            printf "unlocking successful.\n"
+            # printf "unlocking successful.\n"
+            _prompt --text "unlocked $name successfully"
         fi
     }
   '';
diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index 6becc6962735..c2ff298c6f25 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -418,7 +418,11 @@ in
             fi
             ${if isBool cfgZfs.requestEncryptionCredentials
               then optionalString cfgZfs.requestEncryptionCredentials ''
-                zfs load-key -a
+                while true; do
+                  _prompt --text "enter passphrase for '${pool}'"
+                  _read | zfs load-key "${pool}" && break
+                done
+                _prompt --text "unlocked '${pool}' successfully"
               ''
               else concatMapStrings (fs: ''
                 zfs load-key ${fs}
