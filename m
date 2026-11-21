From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] php86Extensions.wikidiff2: unmark broken
Date: Sat, 21 Nov 2026 12:32:27 +0000
Message-ID: <591265.patch.f5f250dc55c3@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/f5f250dc55c32a38be868d23806ed22cc899bc77
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
