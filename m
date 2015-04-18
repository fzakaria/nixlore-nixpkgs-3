From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/58] haskell-ShellCheck build has been fixed upstream.
Date: Sat, 18 Apr 2015 20:32:49 +0000
Message-ID: <7451.patch.2e0fd72d1265@nixpkgs.nixlore.dev>
In-Reply-To: <7451@nixpkgs.nixlore.dev>
References: <7451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7451/commits/2e0fd72d1265d8146854b938449121657d544e72
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
index d4b9f8459a28..f0303c00490c 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-7.10.x.nix
@@ -269,9 +269,6 @@ self: super: {
   cmdlib = markBroken super.cmdlib;
   laborantin-hs = dontDistribute super.laborantin-hs;
 
-  # https://github.com/koalaman/shellcheck/issues/352
-  ShellCheck = markBroken super.ShellCheck;
-
   # https://github.com/cartazio/arithmoi/issues/1
   arithmoi = markBroken super.arithmoi;
   constructible = dontDistribute super.constructible;
