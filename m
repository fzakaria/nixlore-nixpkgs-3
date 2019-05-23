From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/80] Really make sure things are mounted
Date: Thu, 23 May 2019 20:55:17 +0000
Message-ID: <61972.patch.71d33c7b513b@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/71d33c7b513bc47de7a4b2284f2ad3196f1fc699
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 927da30f0446..13d86611166f 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -268,6 +268,9 @@ in
           exec ${pkgs.coreutils}/bin/sleep 5
         fi
       '';
+      check = ''
+        exec ${pkgs.utillinux}/bin/mount -a
+      '';
       requires = [ "udev" ];
     };
 
