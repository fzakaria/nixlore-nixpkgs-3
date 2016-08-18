From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages_ghc710.libmpd: test-suite issue has been fixed upstream
Date: Thu, 18 Aug 2016 12:46:26 +0000
Message-ID: <17818.patch.b8578f80963f@nixpkgs.nixlore.dev>
In-Reply-To: <17818@nixpkgs.nixlore.dev>
References: <17818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17818/commits/b8578f80963fb868d4d7f80a1251ee1c5101d111
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undoes b2f22c8a29e5b84bba1e099a60a5ae5df7496be0
---
 pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index d594170d4580..bf2ca43fc875 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -136,7 +136,6 @@ self: super: {
 
   timezone-series = doJailbreak super.timezone-series;
   timezone-olson = doJailbreak super.timezone-olson;
-  libmpd = dontCheck super.libmpd;
   xmonad-extras = overrideCabal super.xmonad-extras (drv: {
     postPatch = ''
       sed -i -e "s,<\*,<¤,g" XMonad/Actions/Volume.hs
