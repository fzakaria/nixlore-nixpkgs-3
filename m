From: "vi" <me@vikramverma.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [haskell] X11-rm-0.2: A binding to the resource management functions missing from X11.
Date: Sun, 08 Jun 2014 01:34:50 +0000
Message-ID: <2869.patch.23d129377de0@nixpkgs.nixlore.dev>
In-Reply-To: <2869@nixpkgs.nixlore.dev>
References: <2869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2869/commits/23d129377de0d2028df254ee9771a49e717c4a19
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/X11-rm/default.nix           | 14 ++++++++++++++
 pkgs/top-level/haskell-packages.nix                |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/X11-rm/default.nix

diff --git a/pkgs/development/libraries/haskell/X11-rm/default.nix b/pkgs/development/libraries/haskell/X11-rm/default.nix
new file mode 100644
index 000000000000..8ba66dcc4a23
--- /dev/null
+++ b/pkgs/development/libraries/haskell/X11-rm/default.nix
@@ -0,0 +1,14 @@
+{ cabal, X11 }:
+
+cabal.mkDerivation (self: {
+  pname = "X11-rm";
+  version = "0.2";
+  sha256 = "11jxlaad9jgjddd5v8ygy2rdrajrbm9dlp6f0mslvxa2wzn4v4r3";
+  buildDepends = [ X11 ];
+  preConfigure = ''mv Setup.hs Setup.lhs'';
+  meta = {
+    description = "A binding to the resource management functions missing from X11";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index fd35dfb215f6..5d6087ef1da2 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2467,6 +2467,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   X11Xft = callPackage ../development/libraries/haskell/X11-xft {};
 
+  X11rm = callPackage ../development/libraries/haskell/X11-rm {};
+
   xdgBasedir = callPackage ../development/libraries/haskell/xdg-basedir {};
 
   xdot = callPackage ../development/libraries/haskell/xdot {};
