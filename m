From: "Kovacsics Robert" <rmk35@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icon-lang: refactor doc location
Date: Tue, 25 Feb 2020 17:19:45 +0000
Message-ID: <81038.patch.99addb8b342a@nixpkgs.nixlore.dev>
In-Reply-To: <81038@nixpkgs.nixlore.dev>
References: <81038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81038/commits/99addb8b342aa50d4d2c672c64ddff6d3b6ea06f
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/icon-lang/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/icon-lang/default.nix b/pkgs/development/interpreters/icon-lang/default.nix
index cd8ad1502646..02992e718718 100644
--- a/pkgs/development/interpreters/icon-lang/default.nix
+++ b/pkgs/development/interpreters/icon-lang/default.nix
@@ -30,7 +30,12 @@ stdenv.mkDerivation rec {
     in
     "make ${target} name=${platform}";
 
-  installPhase = "make Install dest=$out";
+  installPhase = ''
+    make Install dest=$out
+    rm $out/README
+    mkdir -p $out/share/doc
+    mv $out/doc $out/share/doc/icon
+  '';
 
   meta = with stdenv.lib; {
     description = ''A very high level general-purpose programming language'';
