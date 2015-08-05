From: "obadz" <dav-github@odav.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskell-modules/default.nix: this line of code is invalid but wasn't causing harm thanks to non-strictness
Date: Wed, 05 Aug 2015 19:57:46 +0000
Message-ID: <9130.patch.23f5a23ec725@nixpkgs.nixlore.dev>
In-Reply-To: <9130@nixpkgs.nixlore.dev>
References: <9130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9130/commits/23f5a23ec7251a54918d00aa996bfffcb6b72d3b
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index 04158ae8e9b5..ab3ac6930b90 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -3,8 +3,6 @@
 , overrides ? (self: super: {})
 }:
 
-with ./lib.nix;
-
 let
 
   fix = f: let x = f x // { __unfix__ = f; }; in x;
