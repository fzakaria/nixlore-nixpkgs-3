From: "chessai" <chessai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] use `rec` instead of `let ... in`
Date: Sat, 17 Nov 2018 16:44:01 +0000
Message-ID: <50513.patch.5b0f33a8abde@nixpkgs.nixlore.dev>
In-Reply-To: <50513@nixpkgs.nixlore.dev>
References: <50513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50513/commits/5b0f33a8abde7678e3b2bb9e76e46de61db0c30f
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openconnect_pa/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/openconnect_pa/default.nix b/pkgs/tools/networking/openconnect_pa/default.nix
index ec928d0e40db..6b2499e36f72 100644
--- a/pkgs/tools/networking/openconnect_pa/default.nix
+++ b/pkgs/tools/networking/openconnect_pa/default.nix
@@ -2,12 +2,10 @@
 
 assert (openssl != null) == (gnutls == null);
 
-let
+stdenv.mkDerivation rec {
   version = "unstable-2018-10-08";
   name = "openconnect_pa-${version}";
-in stdenv.mkDerivation rec {
-  inherit name;
-
+  
   outputs = [ "out" "dev" ];
 
   src = fetchFromGitHub {
