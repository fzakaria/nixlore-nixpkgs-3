From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos: initrd/luks: disable input echo for the whole stage
Date: Fri, 15 Sep 2017 22:06:50 +0000
Message-ID: <29441.patch.8c83ba03867e@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441/commits/8c83ba03867e2aef97d331c902e745dc9cafba9d
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/luksroot.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 5f42c76d5d7f..27c1f891f485 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -78,9 +78,15 @@ let
 
     # For Yubikey salt storage
     mkdir -p /crypt-storage
+
+    # Disable all input echo for the whole stage. We could use read -s
+    # instead but that would ocasionally leak characters between read
+    # invocations.
+    stty -echo
   '';
 
   postCommands = ''
+    stty echo
     umount /crypt-storage 2>/dev/null
     umount /crypt-ramfs 2>/dev/null
   '';
@@ -113,8 +119,8 @@ let
                     # ask cryptsetup-askpass
                     echo -n "${device}" > /crypt-ramfs/device
 
-                    # and try reading it from /dev/console
-                    IFS= read -t 1 -rs passphrase
+                    # and try reading it from /dev/console with a timeout
+                    IFS= read -t 1 -r passphrase
                     if [ -n "$passphrase" ]; then
                        ${if luks.reusePassphrases then ''
                          # remember it for the next device
@@ -199,7 +205,7 @@ let
         for try in $(seq 3); do
             ${optionalString yubikey.twoFactor ''
             echo -n "Enter two-factor passphrase: "
-            read -rs k_user
+            read -r k_user
             echo
             ''}
 
