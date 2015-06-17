From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ~/.xprofile and ~/.xsession can be symbolic links
Date: Wed, 17 Jun 2015 16:14:53 +0000
Message-ID: <8370.patch.dabe5e5d723a@nixpkgs.nixlore.dev>
In-Reply-To: <8370@nixpkgs.nixlore.dev>
References: <8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8370/commits/dabe5e5d723a0111bb10417ed2b16e960d74b0d6
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index c5012dbb5e30..0c347cc16190 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -111,12 +111,12 @@ let
       ${cfg.displayManager.sessionCommands}
 
       # Allow the user to execute commands at the beginning of the X session.
-      if test -f ~/.xprofile; then
+      if test -f "$(readlink -f ~/.xprofile)"; then
           source ~/.xprofile
       fi
 
       # Allow the user to setup a custom session type.
-      if test -x ~/.xsession; then
+      if test -x "$(readlink -f ~/.xsession)"; then
           exec ~/.xsession
       else
           if test "$sessionType" = "custom"; then
