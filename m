From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 23 Oct 2014 01:41:20 +0000
Message-ID: <2689.c60181826@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60181826
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention this but considering it's Haddock mis-reporting, there _is_ a simple patch we could apply which would work around this issue, it would involve patching Haddock's `Version.hs` to check the `version` we get from cabal-generated file and replace the leading 0. Something like this:
```
diff --git a/haddock-api/src/Haddock/Version.hs b/haddock-api/src/Haddock/Version.hs
index 2ef3a25..1884aed 100644
--- a/haddock-api/src/Haddock/Version.hs
+++ b/haddock-api/src/Haddock/Version.hs
@@ -19,5 +19,5 @@ import Paths_haddock ( version )
 import Paths_haddock_api ( version )
 #endif
-import Data.Version  ( showVersion )
+import Data.Version  ( showVersion, Version(..) )

 projectName :: String
@@ -28,3 +28,12 @@ projectUrl  = "http://www.haskell.org/haddock/"

 projectVersion :: String
-projectVersion = showVersion version
+projectVersion = showVersion (fixDarwin version)
+
+-- | With nix on Darwin, something peculiar happens and Haddock
+-- reports as being version @0.x.y@ instead of @2.x.y@. This is a
+-- temporary hack.
+--
+-- <https://github.com/NixOS/nixpkgs/issues/2689 original ticket>
+fixDarwin :: Version -> Version
+fixDarwin v@Version {versionBranch = 0:vs} = v { versionBranch = 2:vs }
+fixDarwin v = v
```
The above is written against 2.15 but it would work with on the 2.14.3 shipped with GHC too, modulo applying to a different file.

As the Haddock maintainer I can tell you we're not planning to go into 3.x series any time soon. The filepath may need tweaking depending on what 7.8.4 releases with but otherwise the patch is robust.

This would almost certainly work around this whole problem until it can be tracked down properly (once I managed to beg out OSX shell out of someone).

What do you all think?

Notably, @peti do you think keep such a patch for GHC is reasonable? It should unblock Hydra and seems unobtrusive. It does mean mass-rebuild of Haskell packages unless we only apply it on darwin.
