From: "Nathan van Doorn" <nathan@myrtlesoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.perhaps: add link to pull request fixing dependencies
Date: Fri, 07 Feb 2020 13:41:13 +0000
Message-ID: <79456.patch.8f2cd9b3ff7f@nixpkgs.nixlore.dev>
In-Reply-To: <79456@nixpkgs.nixlore.dev>
References: <79456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79456/commits/8f2cd9b3ff7f7346009970df6ef4f63c39e32eca
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 56fcd4291b28..51cac5cf1319 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1390,6 +1390,7 @@ self: super: {
   prettyprinter_1_6_0 = dontCheck super.prettyprinter_1_6_0;
 
   # the test suite has an overly tight restriction on doctest
+  # See https://github.com/ekmett/perhaps/pull/5
   perhaps = doJailbreak super.perhaps;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
