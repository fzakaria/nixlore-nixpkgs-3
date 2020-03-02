From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gleam: 0.7.0 -> 0.7.1
Date: Mon, 02 Mar 2020 10:12:36 +0000
Message-ID: <81501.patch.ca85e7a20197@nixpkgs.nixlore.dev>
In-Reply-To: <81501@nixpkgs.nixlore.dev>
References: <81501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81501/commits/ca85e7a201977ae2a29fdc862a2397991377d4cb
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
index 9513701f1b56..052f391f9d48 100644
--- a/pkgs/development/compilers/gleam/default.nix
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -2,18 +2,18 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gleam";
-  version = "0.7.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "gleam-lang";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1l9fdghjgyfc0dxqy3jj0hy7v325ypfj5qd1s4ns0kvy4zn0dzp7";
+    sha256 = "0r0xpgvn9q84bw890qjc0r65fjisy0892xdvjnyv7v4d5g0s34zc";
   };
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security ];
 
-  cargoSha256 = "0xsna9g5cinkwa3x571rmakc2i68ggwg151rfq8c07wwgp536129";
+  cargoSha256 = "02f8jag6l0ah4lqc4cq4vymbxjf4l90dvf1kcqp7fcyq2cdqflrk";
 
   meta = with stdenv.lib; {
     description = "A statically typed language for the Erlang VM";
