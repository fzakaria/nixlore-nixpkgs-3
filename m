From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] Unify and fix sudo rules
Date: Tue, 26 Apr 2016 09:00:47 +0000
Message-ID: <14995.patch.faf57098f113@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/faf57098f11369a417dac3c92db78f31d7a8936a
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no point in creating the same rules twice nor in enabling
access to /etc/init.d/* which doesn't exist.

Re #20505
---
 nixos/modules/flyingcircus/platform/default.nix |  6 ------
 nixos/modules/flyingcircus/platform/user.nix    | 12 ++++--------
 2 files changed, 4 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 15d42686d791..eb9f693b9231 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -197,12 +197,6 @@ in
       install -d -m 0755 /srv
     '';
 
-    security.sudo.extraConfig = ''
-      Defaults lecture = never
-      root   ALL=(ALL) SETENV: ALL
-      %wheel ALL=(ALL) NOPASSWD: ALL, SETENV: ALL
-    '';
-
     environment.etc = (
       lib.optionalAttrs (lib.hasAttrByPath ["parameters" "directory_secret"] cfg.enc)
       { "directory.secret".text = cfg.enc.parameters.directory_secret;
diff --git a/nixos/modules/flyingcircus/platform/user.nix b/nixos/modules/flyingcircus/platform/user.nix
index d9ac25613bc9..591ab7b13b1d 100644
--- a/nixos/modules/flyingcircus/platform/user.nix
+++ b/nixos/modules/flyingcircus/platform/user.nix
@@ -171,23 +171,19 @@ in
 
     security.sudo.extraConfig = ''
       Defaults set_home,!authenticate,!mail_no_user,env_keep+=SSH_AUTH_SOCK
+      Defaults lecture = never
 
       ## Cmnd alias specification
-      Cmnd_Alias  NGINX = /etc/init.d/nginx
-      Cmnd_Alias  LOCALCONFIG = /usr/local/sbin/localconfig, \
-            /usr/local/sbin/localconfig -v
       Cmnd_Alias  REBOOT = /sbin/reboot, \
             /sbin/shutdown -r now, \
             /sbin/shutdown -h now
 
       ## User privilege specification
-      root ALL=(ALL) ALL
+      root   ALL=(ALL) SETENV: ALL
+      %wheel ALL=(ALL) NOPASSWD: ALL, SETENV: ALL
 
-      %wheel ALL=(ALL) PASSWD: ALL
       %sudo-srv ALL=(%service:service) ALL
-      %sudo-srv ALL=(root) NGINX, LOCALCONFIG, REBOOT
-      %service ALL=(root) NGINX, LOCALCONFIG
-
+      %sudo-srv ALL=(root) REBOOT
 
       # Allow unrestricted access to super admins
       %admins ALL=(ALL) PASSWD: ALL
