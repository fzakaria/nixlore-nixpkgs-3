From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] !fixup
Date: Tue, 12 Mar 2019 22:50:53 +0000
Message-ID: <57549.patch.1ace91b1a836@nixpkgs.nixlore.dev>
In-Reply-To: <57549@nixpkgs.nixlore.dev>
References: <57549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57549/commits/1ace91b1a83625717178b565ffcd7382720c8958
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/janet/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index 7daf767b71d2..5e469d1b25f2 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchFromGitHub }:
+
 stdenv.mkDerivation rec {
   name = "janet-${version}";
 
@@ -12,15 +13,9 @@ stdenv.mkDerivation rec {
   };
 
   JANET_BUILD=''\"release\"'';
+  PREFIX = placeholder "out";
 
-  buildPhase = ''
-    PREFIX="$out" make
-  '';
-
-  installPhase = ''
-    mkdir "$out"
-    PREFIX="$out" make install
-  '';
+  doCheck = true;
 
   meta = with stdenv.lib; {
     description = "Janet programming language";
