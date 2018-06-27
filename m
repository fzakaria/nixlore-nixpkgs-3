From: "Karl Meakin" <Karlwfmeakin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Move sourcing of `~/.xprofile` towards start of xsession script
Date: Wed, 27 Jun 2018 21:04:30 +0000
Message-ID: <42677.patch.36f316e6bdd2@nixpkgs.nixlore.dev>
In-Reply-To: <42677@nixpkgs.nixlore.dev>
References: <42677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42677/commits/36f316e6bdd227034505762681f836ce65434b59
X-GitHub-Login: Kmeakin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/display-managers/default.nix  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index ef11b516c6a8..b2dfc3931ba6 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -62,6 +62,11 @@ let
       . /etc/profile
       cd "$HOME"
 
+      # Allow the user to execute commands at the beginning of the X session.
+      if test -f ~/.xprofile; then
+          source ~/.xprofile
+      fi
+
       # The first argument of this script is the session type.
       sessionType="$1"
       if [ "$sessionType" = default ]; then sessionType=""; fi
@@ -123,11 +128,6 @@ let
 
       ${cfg.displayManager.sessionCommands}
 
-      # Allow the user to execute commands at the beginning of the X session.
-      if test -f ~/.xprofile; then
-          source ~/.xprofile
-      fi
-
       # Start systemd user services for graphical sessions
       ${config.systemd.package}/bin/systemctl --user start graphical-session.target
 
