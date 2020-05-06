From: "Sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Inherit pname and version instead of setting name explicitly
Date: Wed, 06 May 2020 00:58:35 +0000
Message-ID: <87034.patch.ed5943c9b103@nixpkgs.nixlore.dev>
In-Reply-To: <87034@nixpkgs.nixlore.dev>
References: <87034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87034/commits/ed5943c9b10366622947e136adecba84ac5919db
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/games/mari0/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/mari0/default.nix b/pkgs/games/mari0/default.nix
index 9c443b09dc7f..b8c4ea281dfd 100644
--- a/pkgs/games/mari0/default.nix
+++ b/pkgs/games/mari0/default.nix
@@ -16,7 +16,7 @@ let
 in
 
 stdenv.mkDerivation {
-  name = "${pname}-${version}";
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "Stabyourself";
