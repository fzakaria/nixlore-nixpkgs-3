From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] Apply suggestions from code review
Date: Sat, 17 Nov 2018 16:44:00 +0000
Message-ID: <50513.patch.86dc05c920e9@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/86dc05c920e9c529202a036508f678a9bd149439
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: chessai <chessai@users.noreply.github.com>
---
 pkgs/tools/networking/openconnect_pa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index 4fbae644f18d..ec928d0e40db 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -5,7 +5,7 @@ assert (openssl != null) == (gnutls == null);
 let
   version = "unstable-2018-10-08";
   name = "openconnect_pa-${version}";
-in stdenv.mkDerivation {
+in stdenv.mkDerivation rec {
   inherit name;
 
   outputs = [ "out" "dev" ];
