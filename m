From: "Emmanuel Rosa" <emmanuelrosa@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmobar: tzdata patch
Date: Sat, 16 Nov 2019 17:52:23 +0000
Message-ID: <73510.patch.e168c9ae1eab@nixpkgs.nixlore.dev>
In-Reply-To: <73510@nixpkgs.nixlore.dev>
References: <73510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73510/commits/e168c9ae1eabfccb979d1f1566593176e9e893d2
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DateZone xmobar plugin uses the hard-coded path /usr/share/zoneinfo
for timezone information. This change patches DateZone.hs to look up the
zoneinfo path in the TZDIR environment variable.

Closes #73152
---
 .../haskell-modules/configuration-nix.nix     |  4 ++
 .../patches/xmobar-tzdir.patch                | 43 +++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/xmobar-tzdir.patch

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index dbdad1ddf1d0..a17efb249052 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -636,4 +636,8 @@ self: super: builtins.intersectAttrs super {
   # need it during the build itself, too.
   cairo = addBuildTool super.cairo self.buildHaskellPackages.gtk2hs-buildtools;
   pango = disableHardening (addBuildTool super.pango self.buildHaskellPackages.gtk2hs-buildtools) ["fortify"];
+
+  # The DateZone xmobar plugin has the hardcoded path /usr/share/zoneinfo
+  # Essentially, this backports upstream PR https://github.com/jaor/xmobar/pull/411
+  xmobar = appendPatch super.xmobar ./patches/xmobar-tzdir.patch;
 }
diff --git a/pkgs/development/haskell-modules/patches/xmobar-tzdir.patch b/pkgs/development/haskell-modules/patches/xmobar-tzdir.patch
new file mode 100644
index 000000000000..1b3a93c1e111
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/xmobar-tzdir.patch
@@ -0,0 +1,43 @@
+commit d3b962ff8ea0a26bffba69ec27beed11d82b4908
+Author: Emmanuel Rosa <emmanuelrosa@protonmail.com>
+Date:   Sun Nov 17 12:05:41 2019 +0700
+
+    DateZone: get timezone series from TZDIR
+    
+    The DateZone plugin calls `getTimeZoneSeriesFromOlsonFile` using the
+    hard-coded path /usr/share/zoneinfo. While that may work just fine on
+    most Linux distros, it does not work on NixOS since that directory is
+    always locates somewhere under /nix/store.
+    
+    Based on mild research, it seems the environment variable TZDIR is
+    commonly set to the absolute path to `zoneinfo` (but without a trailing
+    slash).
+    
+    This change modifies the DateZone plugin to first try getting
+    the zoneinfo path from the TZDIR environment variable, falling back
+    to the hard-coded path /usr/share/zoneinfo
+
+diff --git a/src/Xmobar/Plugins/DateZone.hs b/src/Xmobar/Plugins/DateZone.hs
+index 22be6c2..35767a8 100644
+--- a/src/Xmobar/Plugins/DateZone.hs
++++ b/src/Xmobar/Plugins/DateZone.hs
+@@ -28,6 +28,9 @@ import Xmobar.Run.Exec
+ import Control.Concurrent.STM
+ 
+ import System.IO.Unsafe
++import System.Environment (lookupEnv)
++
++import Data.Maybe (fromMaybe)
+ 
+ import Data.Time.Format
+ import Data.Time.LocalTime
+@@ -63,7 +66,8 @@ instance Exec DateZone where
+       locale <- getTimeLocale
+       atomically $ putTMVar localeLock lock
+       if z /= "" then do
+-        timeZone <- getTimeZoneSeriesFromOlsonFile ("/usr/share/zoneinfo/" ++ z)
++        tzdir <- lookupEnv "TZDIR"
++        timeZone <- getTimeZoneSeriesFromOlsonFile ((fromMaybe "/usr/share/zoneinfo" tzdir) ++ "/" ++ z)
+         go (dateZone f locale timeZone)
+        else
+         go (date f locale)
