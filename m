From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hid-listen: fix darwin build
Date: Tue, 18 Jul 2017 12:28:59 +0000
Message-ID: <27467.patch.61ef8c5666e1@nixpkgs.nixlore.dev>
In-Reply-To: <27467@nixpkgs.nixlore.dev>
References: <27467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27467/commits/61ef8c5666e1a27cc0efa9ed28aca1fecbd05349
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hid-listen/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/hid-listen/default.nix b/pkgs/tools/misc/hid-listen/default.nix
index 916a6afa66b1..256d9a1a16bd 100644
--- a/pkgs/tools/misc/hid-listen/default.nix
+++ b/pkgs/tools/misc/hid-listen/default.nix
@@ -1,5 +1,7 @@
 { stdenv, fetchzip }:
-stdenv.mkDerivation rec {
+let
+  osName = if stdenv.isDarwin then "DARWIN" else "LINUX";
+in stdenv.mkDerivation rec {
   name = "hid-listen";
   version = "1.01";
 
@@ -9,6 +11,10 @@ stdenv.mkDerivation rec {
     sha256 = "0sd4dvi39fl4vy880mg531ryks5zglfz5mdyyqr7x6qv056ffx9w";
   };
 
+  # if we don't set CC explictly, the Makefile defaults to gcc which won't work
+  # on Darwin (darwin uses clang)
+  buildFlags = ["CC=cc" "OS=${osName}"];
+
   installPhase = ''
     mkdir -p $out/bin
     mv ./hid_listen $out/bin/hid_listen
