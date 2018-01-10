From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules: disable hashable tests on armv7l-linux.
Date: Wed, 10 Jan 2018 02:08:59 +0000
Message-ID: <33683.patch.c05378b730bd@nixpkgs.nixlore.dev>
In-Reply-To: <33683@nixpkgs.nixlore.dev>
References: <33683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33683/commits/c05378b730bdac2c163777c4f50a2bde07f786bb
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 191a1f9570fa..55fc2968a931 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -928,6 +928,7 @@ self: super: {
 
   # armv7l fixes.
   happy = if pkgs.stdenv.isArm then dontCheck super.happy else super.happy; # Similar to https://ghc.haskell.org/trac/ghc/ticket/13062
+  hashable = if pkgs.stdenv.isArm then dontCheck super.hashable else super.hashable; # https://github.com/tibbe/hashable/issues/95
 
   # Tries to read a file it is not allowed to in the test suite
   load-env = dontCheck super.load-env;
