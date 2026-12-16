From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php86Extensions.wikidiff2: unmark broken
Date: Wed, 16 Dec 2026 15:42:40 +0000
Message-ID: <603241.patch.f6fa1f58c4d0@nixpkgs.nixlore.dev>
In-Reply-To: <603241@nixpkgs.nixlore.dev>
References: <603241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603241/commits/f6fa1f58c4d01c979134cb0a1afd81f6a813a6ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5f250dc55c32a38be868d23806ed22cc899bc77)
---
 pkgs/development/php-packages/wikidiff2/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/php-packages/wikidiff2/default.nix b/pkgs/development/php-packages/wikidiff2/default.nix
index ab5ec4e71ba2..b69b09f416af 100644
--- a/pkgs/development/php-packages/wikidiff2/default.nix
+++ b/pkgs/development/php-packages/wikidiff2/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  php,
   buildPecl,
   fetchFromGitHub,
   pkg-config,
@@ -22,7 +21,6 @@ buildPecl (finalAttrs: {
   buildInputs = [ libthai ];
 
   meta = {
-    broken = lib.versionAtLeast php.version "8.6";
     description = "PHP extension which formats changes between two input texts, producing HTML or JSON";
     license = lib.licenses.gpl2;
     homepage = "https://www.mediawiki.org/wiki/Wikidiff2";
