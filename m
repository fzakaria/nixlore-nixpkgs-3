From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free-game: jailbreak due to new OpenGLRaw version
Date: Sat, 24 May 2014 00:14:21 +0000
Message-ID: <2735.patch.f19d98863761@nixpkgs.nixlore.dev>
In-Reply-To: <2735@nixpkgs.nixlore.dev>
References: <2735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2735/commits/f19d988637618f189e3e4e8d07b18d22155dfe97
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows it to keep building after
ba5473676f867e32e9be5c2225ab4e8c8ded2be2 was pushed. Perhaps we should
add the extra OpenGL versions (2.9.1.0) and specify strict versions so
that it doesn't fail to build in 2 weeks.
---
 pkgs/development/libraries/haskell/free-game/1.0.5.nix | 3 +++
 pkgs/development/libraries/haskell/free-game/1.1.nix   | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/haskell/free-game/1.0.5.nix b/pkgs/development/libraries/haskell/free-game/1.0.5.nix
index f6f057852c2e..b8ac447e9fc3 100644
--- a/pkgs/development/libraries/haskell/free-game/1.0.5.nix
+++ b/pkgs/development/libraries/haskell/free-game/1.0.5.nix
@@ -13,6 +13,9 @@ cabal.mkDerivation (self: {
     hashable JuicyPixels JuicyPixelsUtil lens linear mtl OpenGL
     OpenGLRaw random reflection transformers vector void
   ];
+
+  jailbreak = true;
+
   meta = {
     homepage = "https://github.com/fumieval/free-game";
     description = "Create games for free";
diff --git a/pkgs/development/libraries/haskell/free-game/1.1.nix b/pkgs/development/libraries/haskell/free-game/1.1.nix
index 4d9f57799dba..d10381dd0145 100644
--- a/pkgs/development/libraries/haskell/free-game/1.1.nix
+++ b/pkgs/development/libraries/haskell/free-game/1.1.nix
@@ -13,6 +13,9 @@ cabal.mkDerivation (self: {
     hashable JuicyPixels JuicyPixelsUtil lens linear mtl OpenGL
     OpenGLRaw random reflection transformers vector void
   ];
+
+  jailbreak = true;
+
   meta = {
     homepage = "https://github.com/fumieval/free-game";
     description = "Create games for free";
