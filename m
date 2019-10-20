From: "Norbert Melzer" <nmelzer@nobbz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gleam: add metadata
Date: Sun, 20 Oct 2019 09:26:29 +0000
Message-ID: <71432.patch.c8c4bfaa8220@nixpkgs.nixlore.dev>
In-Reply-To: <71432@nixpkgs.nixlore.dev>
References: <71432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71432/commits/c8c4bfaa82203a938c3a02b33d4357938081ff1f
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
index 3ead6a066150..48babd540ab0 100644
--- a/pkgs/development/compilers/gleam/default.nix
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, rustPlatform, fetchFromGitHub }:
+{ pkgs, rustPlatform, fetchFromGitHub, stdenv }:
 
 rustPlatform.buildRustPackage rec {
   pname = "gleam";
@@ -12,4 +12,11 @@ rustPlatform.buildRustPackage rec {
   }}/gleam";
 
   cargoSha256 = "06dr5p5qin48d9bjai6l46xg14hvhzlwk7fykbjdv7il9z5lpc8v";
+
+  meta = with stdenv.lib; {
+    homepage = "https://gleam.run/";
+    description = "A statically typed language for the Erlang VM";
+    license = licenses.asl20;
+    maintainers = [ maintainers.nobbz ];
+  };
 }
