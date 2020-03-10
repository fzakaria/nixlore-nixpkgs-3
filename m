From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] ats-format: Unbreak by disabling manpage generation
Date: Tue, 10 Mar 2020 08:57:27 +0000
Message-ID: <82225.patch.dc65eab65a7a@nixpkgs.nixlore.dev>
In-Reply-To: <82225@nixpkgs.nixlore.dev>
References: <82225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82225/commits/dc65eab65a7a30d2e32968d679338a1f6c266aac
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  3 +++
 .../haskell-modules/patches/ats-format.patch  | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/ats-format.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0077d0e56d8c..9490d4a83cfd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1222,6 +1222,9 @@ self: super: {
   # Requires dhall >= 1.23.0
   ats-pkg = dontCheck (super.ats-pkg.override { dhall = self.dhall_1_29_0; });
 
+  # Disable manpage generation by patching Setup.hs
+  ats-format = appendPatch super.ats-format ./patches/ats-format.patch;
+
   # Test suite doesn't work with current QuickCheck
   # https://github.com/pruvisto/heap/issues/11
   heap = dontCheck super.heap;
diff --git a/pkgs/development/haskell-modules/patches/ats-format.patch b/pkgs/development/haskell-modules/patches/ats-format.patch
new file mode 100644
index 000000000000..c8af75b6f430
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/ats-format.patch
@@ -0,0 +1,21 @@
+diff --git a/Setup.hs b/Setup.hs
+index ddf27ae..aa3453b 100644
+--- a/Setup.hs
++++ b/Setup.hs
+@@ -1,15 +1,6 @@
+ {-# OPTIONS_GHC -Wall #-}
+ 
+-import           Data.Foldable            (sequence_)
+-import           Distribution.CommandLine
+ import           Distribution.Simple
+-import           System.FilePath
+ 
+ main :: IO ()
+-main = sequence_ [ writeManpages ("man" </> "atsfmt.1") "atsfmt.1"
+-                 , writeBashCompletions "atsfmt"
+-                 , setManpathBash
+-                 , setManpathFish
+-                 , setManpathZsh
+-                 , defaultMain
+-                 ]
++main = defaultMain
