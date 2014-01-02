From: "Pascal Wittmann" <mail@pascal-wittmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Allow the user to execute commands at the beginning of the X session.
Date: Thu, 02 Jan 2014 10:41:10 +0000
Message-ID: <1447.patch.badb4753e48b@nixpkgs.nixlore.dev>
In-Reply-To: <1447@nixpkgs.nixlore.dev>
References: <1447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1447/commits/badb4753e48b80b95bf9688b6fff153a92ec48c3
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between xsession and xprofile is that xsession is exec'd and xprofile is sourced.
So with xprofile all commands after sourcing will still be exectued. This allows for instance
autostarting of applications while configuring the start of a window manager via configuration.nix.
---
 nixos/modules/services/x11/display-managers/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 80f559bddc4d..575386bac0aa 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -103,6 +103,11 @@ let
 
       ${cfg.displayManager.sessionCommands}
 
+      # Allow the user to execute commands at the beginning of the X session.
+      if test -f ~/.xprofile; then
+          source ~/.xprofile
+      fi
+
       # Allow the user to setup a custom session type.
       if test -x ~/.xsession; then
           exec ~/.xsession
