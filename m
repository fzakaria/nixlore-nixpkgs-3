From: "wchresta" <34962284+wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steam: Check for NixOS, improve error message
Date: Sat, 30 Dec 2017 20:33:15 +0000
Message-ID: <33213.patch.f4c9cc6878ee@nixpkgs.nixlore.dev>
In-Reply-To: <33213@nixpkgs.nixlore.dev>
References: <33213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33213/commits/f4c9cc6878ee262730833a98d7fa55cbb29601ac
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 019b1577e15f..49d786284da6 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -108,10 +108,21 @@ in buildFHSUserEnv rec {
 
   runScript = writeScript "steam-wrapper.sh" ''
     #!${stdenv.shell}
-    glxinfo >/dev/null 2>&1
-    if [ ! "$?" = "0" ]; then
-      echo "*** WARNING: Test for 32-bit libGL unsuccessful."
-      echo "             This could mean you forgot to activate hardware.opengl.driSupport32Bit"
+    if [ -f /host/etc/NIXOS ]; then   # Check only useful on NixOS
+      glxinfo >/dev/null 2>&1
+      # If there was an error running glxinfo, we know something is wrong with the configuration
+      if [ $? -ne 0 ]; then
+        cat <<EOF > /dev/stderr
+    **
+    WARNING: Steam is not set up. Add the following options to /etc/nixos/configuration.nix
+    and then run \`sudo nixos-rebuild switch\`:
+    { 
+      hardware.opengl.driSupport32Bit = true;
+      hardware.pulseaudio.support32Bit = true;
+    }
+    **
+    EOF
+      fi
     fi
     steam
   '';
