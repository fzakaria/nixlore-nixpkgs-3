From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added xmobar with all_extensions enabled.
Date: Fri, 23 May 2014 13:43:25 +0000
Message-ID: <2728.patch.33f887867bbf@nixpkgs.nixlore.dev>
In-Reply-To: <2728@nixpkgs.nixlore.dev>
References: <2728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2728/commits/33f887867bbf4c90d6142605584076bdb0311a69
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/xmobar/all_extensions.nix            | 26 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/xmobar/all_extensions.nix

diff --git a/pkgs/applications/misc/xmobar/all_extensions.nix b/pkgs/applications/misc/xmobar/all_extensions.nix
new file mode 100644
index 000000000000..824e7357fc8c
--- /dev/null
+++ b/pkgs/applications/misc/xmobar/all_extensions.nix
@@ -0,0 +1,26 @@
+{ cabal, alsaCore, alsaMixer, dbus, libmpd, filepath, hinotify, HTTP
+, libXrandr, mtl, parsec, regexCompat, stm, text, time, timezoneOlson
+, timezoneSeries, utf8String, wirelesstools, X11, X11Xft
+}:
+
+cabal.mkDerivation (self: {
+  pname = "xmobar";
+  version = "0.20.1";
+  sha256 = "16jfgn6ciqxrwj6qjhbcpms7mzlbxfaxyxfxp64xvnw626xlpjvk";
+  isLibrary = false;
+  isExecutable = true;
+  buildDepends = [
+    alsaCore alsaMixer dbus libmpd filepath hinotify HTTP mtl parsec
+    regexCompat stm text time timezoneOlson timezoneSeries utf8String
+    X11 X11Xft
+  ];
+  extraLibraries = [ libXrandr wirelesstools ];
+  configureFlags = "-fall_extensions";
+  meta = {
+    homepage = "http://projects.haskell.org/xmobar/";
+    description = "A Minimalistic Text Based Status Bar";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.andres ];
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 1e7a72977582..81437bc1c74e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -3073,6 +3073,8 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   xmobar = callPackage ../applications/misc/xmobar {};
 
+  xmobarFull = callPackage ../applications/misc/xmobar/all_extensions.nix {};
+
   xmonad = callPackage ../applications/window-managers/xmonad {};
 
   xmonadContrib = callPackage ../applications/window-managers/xmonad/xmonad-contrib.nix {};
