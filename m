From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: limit size of systemd journal to 256M by default
Date: Tue, 06 May 2014 10:22:22 +0000
Message-ID: <2539.patch.43ac153705d1@nixpkgs.nixlore.dev>
In-Reply-To: <2539@nixpkgs.nixlore.dev>
References: <2539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2539/commits/43ac153705d1b51b14d2a5ba46708e1a395e7a47
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd default is 10% of FS, which is IMHO way too much.
Perhaps that was the reason why simple look at tail of the logs
took reading hundreds of megabytes (for the single last log message to appear).
---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 764d7775e98d..caf0c5180f84 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -606,7 +606,7 @@ in
     };
 
     services.journald.extraConfig = mkOption {
-      default = "";
+      default = "SystemMaxUse=256M";
       type = types.lines;
       example = "Storage=volatile";
       description = ''
