From: "Marc Scholten" <marc@pedigital.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: Fixed libiconv error
Date: Mon, 13 Jun 2016 16:43:58 +0000
Message-ID: <16211.patch.d1219ba68fdd@nixpkgs.nixlore.dev>
In-Reply-To: <16211@nixpkgs.nixlore.dev>
References: <16211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16211/commits/d1219ba68fddab1a0a714a999ae192bc8dfe722e
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 5d20a0ee8c8d..5dfd1b85567a 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -23,8 +23,7 @@ let
 
       configureFlags = [
         "EXTENSION_DIR=$(out)/lib/php/extensions"
-        "--with-iconv=${libiconv}"
-      ];
+      ] ++ lib.optional stdenv.isDarwin "--with-iconv=${libiconv}";
 
       flags = {
 
