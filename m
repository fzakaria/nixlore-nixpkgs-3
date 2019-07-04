From: "sjau" <github.com@sjau.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] Fixing typo
Date: Thu, 04 Jul 2019 15:54:12 +0000
Message-ID: <64306.patch.2559bff51074@nixpkgs.nixlore.dev>
In-Reply-To: <64306@nixpkgs.nixlore.dev>
References: <64306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64306/commits/2559bff51074b75c294bae9ebb3da0b194083f3f
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/filesystems/zfs.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index f4708bf2173f..bef6251fd733 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -21,7 +21,7 @@ let
   enableAutoSnapshots = cfgSnapshots.enable;
   enableAutoScrub = cfgScrub.enable;
   enableZfs = inInitrd || inSystem || enableAutoSnapshots || enableAutoScrub;
-  enableZED = cfgZEd.enable;
+  enableZED = cfgZED.enable;
   
   kernel = config.boot.kernelPackages;
 
@@ -527,12 +527,13 @@ in
 
       email.program = mkOption {
         type = types.nullOr types.str;
-        default = null;
+        default = "sendmail";
         example = "mail";
         description = ''
           Name or path of executable responsible for sending notifications via email;
           the mail program must be capable of reading a message body from stdin.
           Email will only be sent if an email address is defined.
+          By default it will use pkgs.system-sendmail.
         '';
       };
 
@@ -881,4 +882,4 @@ in
     })
     
   ];
-}
\ No newline at end of file
+}
