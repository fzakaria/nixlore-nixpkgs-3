From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmonad: Allow alternative path
Date: Tue, 08 Nov 2016 18:18:19 +0000
Message-ID: <20260.patch.4b2fb778495d@nixpkgs.nixlore.dev>
In-Reply-To: <20260@nixpkgs.nixlore.dev>
References: <20260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20260/commits/4b2fb778495d0f0656049f9bcfc5c7bfea1f1a5e
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/patches/xmonad-nix.patch      | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/patches/xmonad-nix.patch b/pkgs/development/haskell-modules/patches/xmonad-nix.patch
index cfce819747f5..2fbe124f9313 100644
--- a/pkgs/development/haskell-modules/patches/xmonad-nix.patch
+++ b/pkgs/development/haskell-modules/patches/xmonad-nix.patch
@@ -8,6 +8,19 @@
  import Graphics.X11.Xlib
  import Graphics.X11.Xlib.Extras (Event)
  import Data.Typeable
+@@ -433,7 +433,11 @@
+
+ -- | Return the path to @~\/.xmonad@.
+ getXMonadDir :: MonadIO m => m String
+-getXMonadDir = io $ getAppUserDataDirectory "xmonad"
++getXMonadDir = io $ do e <- userExists; if e then user else (return "/etc/xmonad")
++  where
++  user = getAppUserDataDirectory "xmonad"
++  userExists = user >>= doesDirectoryExist
++
+
+ -- | 'recompile force', recompile @~\/.xmonad\/xmonad.hs@ when any of the
+ -- following apply:
 @@ -463,6 +464,7 @@ recompile force = io $ do
          err  = base ++ ".errors"
          src  = base ++ ".hs"
@@ -23,7 +36,7 @@
 -            waitForProcess =<< runProcess "ghc" ["--make", "xmonad.hs", "-i", "-ilib", "-fforce-recomp", "-main-is", "main", "-v0", "-o",binn] (Just dir)
 +            waitForProcess =<< runProcess ghc ["--make", "xmonad.hs", "-i", "-ilib", "-fforce-recomp", "-main-is", "main", "-v0", "-o",binn] (Just dir)
                                      Nothing Nothing Nothing (Just h)
- 
+
          -- re-enable SIGCHLD:
 @@ -480,6 +482,7 @@ recompile force = io $ do
          -- now, if it fails, run xmessage to let the user know:
