From: "embr" <hi@liclac.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jool: removed kernel version assertion
Date: Sat, 20 Apr 2019 08:57:45 +0000
Message-ID: <59920.patch.d88c68167a4f@nixpkgs.nixlore.dev>
In-Reply-To: <59920@nixpkgs.nixlore.dev>
References: <59920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59920/commits/d88c68167a4fc22a1d1ca83ebe9595c9a2c26583
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this really makes sense, because upstream doesn't list any constraints on supported kernel versions, and worst case it'll just fail to build.
---
 pkgs/os-specific/linux/jool/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/jool/default.nix b/pkgs/os-specific/linux/jool/default.nix
index d398b46166a3..8d170583a6cd 100644
--- a/pkgs/os-specific/linux/jool/default.nix
+++ b/pkgs/os-specific/linux/jool/default.nix
@@ -1,7 +1,5 @@
 { stdenv, fetchFromGitHub, kernel }:
 
-assert stdenv.lib.versionOlder kernel.version "4.20";
-
 let
   sourceAttrs = (import ./source.nix) { inherit fetchFromGitHub; };
 in
