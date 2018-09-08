From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos: xserver.displayManager: use slim for automatic logins
Date: Sat, 08 Sep 2018 21:19:13 +0000
Message-ID: <46396.patch.167bbf71a4ef@nixpkgs.nixlore.dev>
In-Reply-To: <46396@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396/commits/167bbf71a4efb7cb26e9f5ab1b0144c9be233749
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lightdm` is not that light for automatic logins: it runs two processes
three threads each (while slim runs one of each) all of which stay in
memory even after login is finished. Meanwhile, `auto` users usually
want the display manager to get out of their way, not to pollute their
system with six useless threads.  Moreover, the closure size of slim+theme
in its default config in NixOS is 53M, while the similar closure size of
lightdm+greeter+theme is 254M.

This reverts a part of commit fc035da4a4a39d860e0edea0c95c6ca2de79e889.
---
 nixos/modules/services/x11/display-managers/auto.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/auto.nix b/nixos/modules/services/x11/display-managers/auto.nix
index 1068a344e0cf..a9a96bcb8c31 100644
--- a/nixos/modules/services/x11/display-managers/auto.nix
+++ b/nixos/modules/services/x11/display-managers/auto.nix
@@ -41,12 +41,10 @@ in
 
   config = mkIf cfg.enable {
 
-    services.xserver.displayManager.lightdm = {
+    services.xserver.displayManager.slim = {
       enable = true;
-      autoLogin = {
-        enable = true;
-        user = cfg.user;
-      };
+      autoLogin = true;
+      defaultUser = cfg.user;
     };
 
     # lightdm by default doesn't allow auto login for root, which is
