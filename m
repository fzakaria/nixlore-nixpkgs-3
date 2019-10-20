From: "Norbert Melzer" <nmelzer@nobbz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gleam: reorganize a bit
Date: Sun, 20 Oct 2019 09:26:30 +0000
Message-ID: <71432.patch.f2e615bd350a@nixpkgs.nixlore.dev>
In-Reply-To: <71432@nixpkgs.nixlore.dev>
References: <71432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71432/commits/f2e615bd350a175ff43bcbbd60227c82ea13550b
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
index 48babd540ab0..2a837b0df4ec 100644
--- a/pkgs/development/compilers/gleam/default.nix
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -1,15 +1,19 @@
 { pkgs, rustPlatform, fetchFromGitHub, stdenv }:
 
-rustPlatform.buildRustPackage rec {
-  pname = "gleam";
+let
   version = "0.4.1";
 
-  src = "${fetchFromGitHub {
+  github = fetchFromGitHub {
     owner = "lpil";
     repo = "gleam";
     rev = "v${version}";
     sha256 = "0d341aqgvnx5881wbwlb7r5l5ybfw69cq7jv25f1wac2cfhzl4xh";
-  }}/gleam";
+  };
+in rustPlatform.buildRustPackage {
+  pname = "gleam";
+  inherit version;
+
+  src = "${github}/gleam";
 
   cargoSha256 = "06dr5p5qin48d9bjai6l46xg14hvhzlwk7fykbjdv7il9z5lpc8v";
 
