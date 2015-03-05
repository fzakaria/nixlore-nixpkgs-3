From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lightdm: fix tty1
Date: Thu, 05 Mar 2015 14:52:21 +0000
Message-ID: <6678.patch.5e7026f17106@nixpkgs.nixlore.dev>
In-Reply-To: <6678@nixpkgs.nixlore.dev>
References: <6678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6678/commits/5e7026f17106ab4c452972ff4414fa998193bb8c
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/lightdm.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index 98e3fd6d6a5d..fe253e4a6546 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -4,7 +4,8 @@ with lib;
 
 let
 
-  dmcfg = config.services.xserver.displayManager;
+  xcfg = config.services.xserver;
+  dmcfg = xcfg.displayManager;
   xEnv = config.systemd.services."display-manager".environment;
   cfg = dmcfg.lightdm;
 
@@ -15,7 +16,7 @@ let
     ''
       #! /bin/sh
       ${concatMapStrings (n: "export ${n}=\"${getAttr n xEnv}\"\n") (attrNames xEnv)}
-      exec ${dmcfg.xserverBin} ${dmcfg.xserverArgs}
+      exec ${dmcfg.xserverBin} ${dmcfg.xserverArgs} "$@"
     '';
 
   # The default greeter provided with this expression is the GTK greeter.
@@ -56,11 +57,13 @@ let
       greeter-user = ${config.users.extraUsers.lightdm.name}
       greeters-directory = ${cfg.greeter.package}
       sessions-directory = ${dmcfg.session.desktops}
+      minimum-vt = ${toString xcfg.tty}
 
       [SeatDefaults]
       xserver-command = ${xserverWrapper}
       session-wrapper = ${dmcfg.session.script}
       greeter-session = ${cfg.greeter.name}
+      xserver-allow-tcp = ${if xcfg.enableTCP then "true" else "false"}
     '';
 
 in
