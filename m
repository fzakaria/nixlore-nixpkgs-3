From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcanist: bring back php with curl and json
Date: Tue, 07 Apr 2020 22:30:58 +0000
Message-ID: <84674.patch.cf31d9b2a5b9@nixpkgs.nixlore.dev>
In-Reply-To: <84674@nixpkgs.nixlore.dev>
References: <84674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84674/commits/cf31d9b2a5b9d36347d071ed061c6577617c8c88
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arcanist needs this these two extensions to work.
---
 pkgs/development/tools/misc/arcanist/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/arcanist/default.nix b/pkgs/development/tools/misc/arcanist/default.nix
index 5eeae0ece5cd..9d8c05a55e69 100644
--- a/pkgs/development/tools/misc/arcanist/default.nix
+++ b/pkgs/development/tools/misc/arcanist/default.nix
@@ -13,13 +13,14 @@ let
     rev = "21a1828ea06cf031e93082db8664d73efc88290a";
     sha256 = "05rq9l9z7446ks270viay57r5ibx702b5bnlf4ck529zc4abympx";
   };
+  php' = php.withExtensions (e: with e; [ curl json ]);
 in
 stdenv.mkDerivation {
   pname = "arcanist";
   version = "20200127";
 
   src = [ arcanist libphutil ];
-  buildInputs = [ php makeWrapper flex ];
+  buildInputs = [ php' makeWrapper flex ];
 
   unpackPhase = ''
     cp -aR ${libphutil} libphutil
@@ -45,7 +46,7 @@ stdenv.mkDerivation {
 
     ln -s $out/libexec/arcanist/bin/arc $out/bin
     wrapProgram $out/bin/arc \
-      --prefix PATH : "${php}/bin"
+      --prefix PATH : "${php'}/bin"
   '';
 
   meta = {
