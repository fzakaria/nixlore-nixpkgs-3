From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.cabal-macosx: Tests don't build with Cabal >= 2.2
Date: Thu, 18 Oct 2018 23:12:56 +0000
Message-ID: <48690.patch.a93c777c63b2@nixpkgs.nixlore.dev>
In-Reply-To: <48690@nixpkgs.nixlore.dev>
References: <48690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48690/commits/a93c777c63b2bf7900209b7a2700649dd5f565e7
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e59e4a67269d..e05f19609ea3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1156,4 +1156,7 @@ self: super: {
   # https://github.com/yesodweb/yesod/issues/1563
   yesod-core = dontCheck super.yesod-core;
 
+  # https://github.com/danfran/cabal-macosx/issues/13
+  cabal-macosx = dontCheck super.cabal-macosx;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
