From: "Pi3r" <pradermecker@yahoo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update configuration-common.nix
Date: Tue, 26 Jun 2018 19:34:41 +0000
Message-ID: <42629.patch.93c0f1c5c4cd@nixpkgs.nixlore.dev>
In-Reply-To: <42629@nixpkgs.nixlore.dev>
References: <42629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42629/commits/93c0f1c5c4cd210350ee238ae74a9714b32d3a3a
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 321b6fb944e3..7baba5424f94 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -919,7 +919,7 @@ self: super: {
   # With ghc-8.2.x haddock would time out for unknown reason
   # See https://github.com/haskell/haddock/issues/679
   language-puppet = dontHaddock super.language-puppet;
-  filecache = dontCheck super.filecache;
+  filecache = overrideCabal super.filecache(drv: { doCheck = !pkgs.stdenv.isDarwin; });
 
   # Missing FlexibleContexts in testsuite
   # https://github.com/EduardSergeev/monad-memo/pull/4
