From: "Ryan Trinkle" <ryan.trinkle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/68] Fix ghcjsDom's compiler detection
Date: Thu, 25 Dec 2014 03:05:54 +0000
Message-ID: <5463.patch.c1c4c85800dc@nixpkgs.nixlore.dev>
In-Reply-To: <5463@nixpkgs.nixlore.dev>
References: <5463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5463/commits/c1c4c85800dc185ebd74aad0df7826de02c399e4
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/ghcjs-dom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/haskell/ghcjs-dom/default.nix b/pkgs/development/libraries/haskell/ghcjs-dom/default.nix
index 73fe973da025..403fc8115083 100644
--- a/pkgs/development/libraries/haskell/ghcjs-dom/default.nix
+++ b/pkgs/development/libraries/haskell/ghcjs-dom/default.nix
@@ -1,5 +1,5 @@
 { cabal, fetchgit, ghc, mtl
-, buildType ? if (builtins.parseDrvName ghc.ghc.name).name == "ghcjs" then "jsffi" else "webkit"
+, buildType ? if ghc.ghc.pname or null == "ghcjs" then "jsffi" else "webkit"
 , ghcjsBase ? null # jsffi dependencies
 , glib ? null, transformers ? null, gtk ? null, webkit ? null # webkit dependencies
 }:
