From: "Georges Dubus" <georges.dubus@numergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: changed $SHELL to /bin/sh
Date: Fri, 18 Apr 2014 14:06:19 +0000
Message-ID: <2312.patch.9fa229f18c71@nixpkgs.nixlore.dev>
In-Reply-To: <2312@nixpkgs.nixlore.dev>
References: <2312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2312/commits/9fa229f18c711e91ac8f91adde3979f4a5c75b6b
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$SHELL is not always bash, /bin/sh always is
---
 nixos/modules/installer/tools/nixos-rebuild.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 mode change 100644 => 100755 nixos/modules/installer/tools/nixos-rebuild.sh

diff --git a/nixos/modules/installer/tools/nixos-rebuild.sh b/nixos/modules/installer/tools/nixos-rebuild.sh
old mode 100644
new mode 100755
index 2d137dd52add..05ede0ea6ba3
--- a/nixos/modules/installer/tools/nixos-rebuild.sh
+++ b/nixos/modules/installer/tools/nixos-rebuild.sh
@@ -100,7 +100,7 @@ fi
 if [ -z "$_NIXOS_REBUILD_REEXEC" -a -n "$canRun" ]; then
     if p=$(nix-instantiate --find-file nixpkgs/nixos/modules/installer/tools/nixos-rebuild.sh "${extraBuildFlags[@]}"); then
         export _NIXOS_REBUILD_REEXEC=1
-        exec $SHELL -e $p "${origArgs[@]}"
+        exec /bin/sh -e $p "${origArgs[@]}"
         exit 1
     fi
 fi
@@ -160,7 +160,7 @@ fi
 # nixos-version shows something useful).
 if [ -n "$canRun" ]; then
     if nixpkgs=$(nix-instantiate --find-file nixpkgs "${extraBuildFlags[@]}"); then
-        suffix=$($SHELL $nixpkgs/nixos/modules/installer/tools/get-version-suffix "${extraBuildFlags[@]}" || true)
+        suffix=$(/bin/sh $nixpkgs/nixos/modules/installer/tools/get-version-suffix "${extraBuildFlags[@]}" || true)
         if [ -n "$suffix" ]; then
             echo -n "$suffix" > "$nixpkgs/.version-suffix" || true
         fi
