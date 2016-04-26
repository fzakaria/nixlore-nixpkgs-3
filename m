From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] Switch reboot sudo rules to systemctl-based commands.
Date: Tue, 26 Apr 2016 09:01:05 +0000
Message-ID: <14995.patch.26d6184e5c49@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/26d6184e5c49f4fd29ab923efeb231ede0723060
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/user.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/user.nix b/nixos/modules/flyingcircus/platform/user.nix
index 591ab7b13b1d..04ddc64923db 100644
--- a/nixos/modules/flyingcircus/platform/user.nix
+++ b/nixos/modules/flyingcircus/platform/user.nix
@@ -174,9 +174,8 @@ in
       Defaults lecture = never
 
       ## Cmnd alias specification
-      Cmnd_Alias  REBOOT = /sbin/reboot, \
-            /sbin/shutdown -r now, \
-            /sbin/shutdown -h now
+      Cmnd_Alias  REBOOT = ${pkgs.systemd}/bin/systemctl reboot, \
+            ${pkgs.systemd}/bin/systemctl poweroff
 
       ## User privilege specification
       root   ALL=(ALL) SETENV: ALL
