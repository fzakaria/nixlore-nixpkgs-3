From: "obadz" <obadz-git@obadz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-enter: specify absolute path to bash
Date: Sun, 04 Mar 2018 00:28:26 +0000
Message-ID: <36272.patch.80ea345494b8@nixpkgs.nixlore.dev>
In-Reply-To: <36272@nixpkgs.nixlore.dev>
References: <36272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36272/commits/80ea345494b8411902ad41fa2bdc9b31a8dadc36
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not doing so makes it impossible to use nixos-enter from a non-NixOS
distro
---
 nixos/modules/installer/tools/nixos-enter.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
index 122d9fdcd29b..679391189612 100644
--- a/nixos/modules/installer/tools/nixos-enter.sh
+++ b/nixos/modules/installer/tools/nixos-enter.sh
@@ -15,8 +15,8 @@ else
 fi
 
 mountPoint=/mnt
-command=("bash" "--login")
 system=/nix/var/nix/profiles/system
+command=($system/sw/bin/bash "--login")
 
 while [ "$#" -gt 0 ]; do
     i="$1"; shift 1
@@ -32,7 +32,7 @@ while [ "$#" -gt 0 ]; do
             exit 1
             ;;
         --command|-c)
-            command=("bash" "-c" "$1")
+            command=($system/sw/bin/bash "-c" "$1")
             shift 1
             ;;
         --)
