From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos-install: make user-supplied Nix options override default ones
Date: Tue, 13 Feb 2018 13:34:38 +0000
Message-ID: <34930.patch.68b97937794a@nixpkgs.nixlore.dev>
In-Reply-To: <34930@nixpkgs.nixlore.dev>
References: <34930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34930/commits/68b97937794a5b02c804b304ca466a09d79c9087
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for e.g. overriding binary-caches.
---
 nixos/modules/installer/tools/nixos-install.sh | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index f994d5b4bde1..e8d711c2038e 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -22,7 +22,7 @@ if [ "$(id -u)" = 0 ]; then
 fi
 
 # Parse the command line for the -I flag
-extraBuildFlags=()
+extraBuildFlagsAfter=()
 chrootCommand=(/run/current-system/sw/bin/bash)
 buildUsersGroup="nixbld"
 
@@ -31,12 +31,12 @@ while [ "$#" -gt 0 ]; do
     case "$i" in
         --max-jobs|-j|--cores|-I)
             j="$1"; shift 1
-            extraBuildFlags+=("$i" "$j")
+            extraBuildFlagsAfter+=("$i" "$j")
             ;;
         --option)
             j="$1"; shift 1
             k="$1"; shift 1
-            extraBuildFlags+=("$i" "$j" "$k")
+            extraBuildFlagsAfter+=("$i" "$j" "$k")
             ;;
         --root)
             mountPoint="$1"; shift 1
@@ -55,7 +55,7 @@ while [ "$#" -gt 0 ]; do
             noBootLoader=1
             ;;
         --show-trace)
-            extraBuildFlags+=("$i")
+            extraBuildFlagsAfter+=("$i")
             ;;
         --chroot)
             runChroot=1
@@ -98,6 +98,9 @@ if [ ! -e "$mountPoint/$NIXOS_CONFIG" ] && [ -z "$closure" ]; then
 fi
 
 
+# Build flags for Nix.
+extraBuildFlags=()
+
 # Builds will use users that are members of this group
 extraBuildFlags+=(--option "build-users-group" "$buildUsersGroup")
 
@@ -106,6 +109,9 @@ extraBuildFlags+=(--option "build-users-group" "$buildUsersGroup")
 binary_caches="$(@perl@/bin/perl -I @nix@/lib/perl5/site_perl/*/* -e 'use Nix::Config; Nix::Config::readConfig; print $Nix::Config::config{"binary-caches"};')"
 extraBuildFlags+=(--option "binary-caches" "$binary_caches")
 
+# Add user flags.
+extraBuildFlags+=("${extraBuildFlagsAfter[@]}")
+
 # We only need nixpkgs in the path if we don't already have a system closure to install
 if [[ -z "$closure" ]]; then
     nixpkgs="$(readlink -f "$(nix-instantiate --find-file nixpkgs)")"
