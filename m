From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] starship: remove openssl from buildInputs
Date: Sun, 22 Dec 2019 16:09:32 +0000
Message-ID: <76177.patch.3715a75d169e@nixpkgs.nixlore.dev>
In-Reply-To: <76177@nixpkgs.nixlore.dev>
References: <76177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76177/commits/3715a75d169e661a9f1d90b55898d10ce6a3befa
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer necessary, as v0.32.1 started using rustls.
https://github.com/starship/starship/commit/d1b725a47cda1047546fb3998ff8f8a61ed4a48b
---
 pkgs/tools/misc/starship/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index c525e25ae06f..5a708c04db39 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -1,5 +1,4 @@
 { stdenv, fetchFromGitHub, rustPlatform
-, pkg-config, openssl
 , libiconv, Security }:
 
 rustPlatform.buildRustPackage rec {
@@ -13,8 +12,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "047nvi231hzwjfci13x8lhszmaccb94mn5lvnyq24zb0im8br6d3";
   };
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ] ++ (stdenv.lib.optionals stdenv.isDarwin [ libiconv Security ]);
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ libiconv Security ];
 
   postPatch = ''
     substituteInPlace src/utils.rs \
