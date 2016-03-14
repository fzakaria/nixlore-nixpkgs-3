From: "Pi3r" <pradermecker@yahoo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove ruby_2_1 constraint on hruby
Date: Mon, 14 Mar 2016 14:42:06 +0000
Message-ID: <13920.patch.e48a9056c3ba@nixpkgs.nixlore.dev>
In-Reply-To: <13920@nixpkgs.nixlore.dev>
References: <13920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13920/commits/e48a9056c3ba0c34b03ea323e9e23d06810d6bab
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current default nixos ruby is now up to 2.x so it should be safe to remove the constraint.
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 34ed3bb19db4..e4ca4acd5ba4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -43,8 +43,7 @@ self: super: {
   statistics = dontCheck super.statistics;
   c2hs = if pkgs.stdenv.isDarwin then dontCheck super.c2hs else super.c2hs;
 
-  # The package doesn't compile with ruby 1.9, which is our default at the moment.
-  hruby = super.hruby.override { ruby = pkgs.ruby_2_1; };
+  hruby = addExtraLibrary (super.hruby) pkgs.ruby;
 
   # help blake finding its native library
   hs-blake2 = super.hs-blake2.override { b2 = pkgs.libb2; };
