From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/80] Make mount runit service persistent
Date: Thu, 23 May 2019 20:55:19 +0000
Message-ID: <61972.patch.b1b42d871a66@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/b1b42d871a66c3c6c147b970e8d159462409db5f
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index d4655a735399..a9a9b6f11066 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -258,12 +258,13 @@ in
 
     runit.services.mounts = {
       script = ''
-        exec ${pkgs.utillinux}/bin/mount -a
+        while true; do
+          ${pkgs.utillinux}/bin/mount -a
+          ${pkgs.inotifyTools}/bin/inotifywait /etc/fstab -e modify
+        done
       '';
       stop = ''
-        if [ "$1" == "0" ]; then
-          exec ${pkgs.inotifyTools}/bin/inotifywait /etc/fstab -e modify
-        else
+        if [ "$1" != "0" ]; then
           >&2 echo '[ init ] retrying mounts'
           exec ${pkgs.coreutils}/bin/sleep 5
         fi
