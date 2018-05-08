From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] haskellPackages.haskell-gi: enable checks back
Date: Tue, 08 May 2018 19:17:22 +0000
Message-ID: <40186.patch.7c698dd228c5@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186/commits/7c698dd228c5abb64972fe8a7cbfc94239625668
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 809c70d0594bc6cc898841ec3b2684c61822c9ba
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 45560de984f3..1bde81c433e7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -422,9 +422,6 @@ self: super: {
   # https://github.com/evanrinehart/mikmod/issues/1
   mikmod = addExtraLibrary super.mikmod pkgs.libmikmod;
 
-  # https://github.com/haskell-gi/haskell-gi/pull/163
-  haskell-gi = dontCheck super.haskell-gi;
-
   # https://github.com/basvandijk/threads/issues/10
   threads = dontCheck super.threads;
 
