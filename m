From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: invoke sudo on non-root switch
Date: Fri, 16 Nov 2018 18:40:57 +0000
Message-ID: <50468.patch.072d202ded2f@nixpkgs.nixlore.dev>
In-Reply-To: <50468@nixpkgs.nixlore.dev>
References: <50468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50468/commits/072d202ded2ff8c202a1feb9358aa7977b31bd3d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to invoke `nixos-rebuild switch` from a user's account that
has the right to run `sudo`.

This is useful in scenarios where the configuration.nix is checked out
somewhere in the user's home.

    NIXOS_CONFIGURATION=$HOME/path/to/configuration.nix nixos-rebuild switch
---
 nixos/modules/installer/tools/nixos-rebuild.sh | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
index 2af73519bc52..abd33c951643 100644
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -107,6 +107,15 @@ if [ "$buildHost" = localhost ]; then
     buildHost=
 fi
 
+# either run as root, or install sudo
+asRoot() {
+    if [[ $UID == 0 ]]; then
+        "$@"
+    else
+        sudo -- "$@"
+    fi
+}
+
 buildHostCmd() {
     if [ -z "$buildHost" ]; then
         "$@"
@@ -119,9 +128,10 @@ buildHostCmd() {
 
 targetHostCmd() {
     if [ -z "$targetHost" ]; then
-        "$@"
+        asRoot "$@"
     else
-        ssh $SSHOPTS "$targetHost" "$@"
+        # the target host user must be root
+        ssh $SSHOPTS "$targetHost" -- "$@"
     fi
 }
 
@@ -196,13 +206,13 @@ fi
 
 # If ‘--upgrade’ is given, run ‘nix-channel --update nixos’.
 if [ -n "$upgrade" -a -z "$_NIXOS_REBUILD_REEXEC" ]; then
-    nix-channel --update nixos
+    asRoot nix-channel --update nixos
 
     # If there are other channels that contain a file called
     # ".update-on-nixos-rebuild", update them as well.
     for channelpath in /nix/var/nix/profiles/per-user/root/channels/*; do
         if [ -e "$channelpath/.update-on-nixos-rebuild" ]; then
-            nix-channel --update "$(basename "$channelpath")"
+            asRoot nix-channel --update "$(basename "$channelpath")"
         fi
     done
 fi
