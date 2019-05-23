From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/80] Wait for /etc/fstab to be modified
Date: Thu, 23 May 2019 20:55:18 +0000
Message-ID: <61972.patch.1159a8ce42c1@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/1159a8ce42c1c03a85384d51b17697465bd5a28b
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 13d86611166f..d4655a735399 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -262,7 +262,7 @@ in
       '';
       stop = ''
         if [ "$1" == "0" ]; then
-          exec ${pkgs.inotifyTools}/bin/inotifywait /etc/fstab
+          exec ${pkgs.inotifyTools}/bin/inotifywait /etc/fstab -e modify
         else
           >&2 echo '[ init ] retrying mounts'
           exec ${pkgs.coreutils}/bin/sleep 5
