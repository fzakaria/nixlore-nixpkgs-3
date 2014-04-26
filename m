From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] FreeType: allow byte-code interpreter and Infinality together
Date: Sat, 26 Apr 2014 03:51:16 +0000
Message-ID: <2406.patch.6227855e3cf9@nixpkgs.nixlore.dev>
In-Reply-To: <2406@nixpkgs.nixlore.dev>
References: <2406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2406/commits/6227855e3cf9746d6a536a1073730589aee4fc09
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/freetype/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
index 235d7e723746..a20810525843 100644
--- a/pkgs/development/libraries/freetype/default.nix
+++ b/pkgs/development/libraries/freetype/default.nix
@@ -6,8 +6,6 @@
 , useInfinality ? true
 }:
 
-assert !(useEncumberedCode && useInfinality); # probably wouldn't make sense
-
 let
 
   version = "2.4.12";
