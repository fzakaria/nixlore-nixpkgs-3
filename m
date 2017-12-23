From: "Joe Doyle" <joethedoyle@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove 'rec' from csfml package
Date: Sat, 23 Dec 2017 03:33:58 +0000
Message-ID: <33000.patch.b5bd5d910690@nixpkgs.nixlore.dev>
In-Reply-To: <33000@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000/commits/b5bd5d910690e1612a99c578788c0d8400075c0a
X-GitHub-Login: jpdoyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/csfml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
index 115b397ba830..5c212035bf8a 100644
--- a/pkgs/development/libraries/csfml/default.nix
+++ b/pkgs/development/libraries/csfml/default.nix
@@ -4,7 +4,7 @@ let
   version = "2.4";
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   name = "csfml-${version}";
   src = fetchurl {
     url = "https://github.com/SFML/CSFML/archive/b5facb85d13bff451a5fd2d088a97472a685576c.tar.gz";
