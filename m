From: "Philip Potter" <philip.g.potter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm: allow `dm-tool lock` to work properly
Date: Sun, 13 Dec 2015 19:19:48 +0000
Message-ID: <11686.patch.6224b97d9988@nixpkgs.nixlore.dev>
In-Reply-To: <11686@nixpkgs.nixlore.dev>
References: <11686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11686/commits/6224b97d9988bb1b3c1685fbd564eb85fc532e23
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #5038.

The `dm-tool lock` command fails to work for reasons described in #5038:
it tries passing arguments to the xserver command, but the wrapper
throws the arguments away and replaces them with different arguments.

I fixed this by specifying the xserver args in the lightdm.conf file
instead of in the wrapper.  This works for lightdm on startup, and also
works for `dm-tool lock` when it later passes a different set of
arguments to start a separate X server on another display.
---
 nixos/modules/services/x11/display-managers/lightdm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm.nix b/nixos/modules/services/x11/display-managers/lightdm.nix
index ac7db3d9adc4..78597b68c554 100644
--- a/nixos/modules/services/x11/display-managers/lightdm.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm.nix
@@ -22,7 +22,7 @@ let
       else additionalArgs="-logfile /var/log/X.$display.log"
       fi
 
-      exec ${dmcfg.xserverBin} ${dmcfg.xserverArgs} $additionalArgs "$@"
+      exec ${dmcfg.xserverBin} $additionalArgs "$@"
     '';
 
   usersConf = writeText "users.conf"
@@ -41,7 +41,7 @@ let
       sessions-directory = ${dmcfg.session.desktops}
 
       [Seat:*]
-      xserver-command = ${xserverWrapper}
+      xserver-command = ${xserverWrapper} ${dmcfg.xserverArgs}
       session-wrapper = ${dmcfg.session.script}
       greeter-session = ${cfg.greeter.name}
       ${cfg.extraSeatDefaults}
