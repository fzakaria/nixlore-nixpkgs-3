From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] racerd: fix broken build on Darwin
Date: Sun, 15 Sep 2019 20:42:04 +0000
Message-ID: <68861.patch.2914e3f52039@nixpkgs.nixlore.dev>
In-Reply-To: <68861@nixpkgs.nixlore.dev>
References: <68861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68861/commits/2914e3f52039cfb8fc0aceadf10678914fd21afe
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on Darwin failing with 'ld: framework not found Security'

Add buildInput darwin.apple_sdk.frameworks.Security
when building on Darwin.

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 pkgs/development/tools/rust/racerd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/racerd/default.nix b/pkgs/development/tools/rust/racerd/default.nix
index bfc30193eeda..64ad912bbaef 100644
--- a/pkgs/development/tools/rust/racerd/default.nix
+++ b/pkgs/development/tools/rust/racerd/default.nix
@@ -2,6 +2,8 @@
 
 with rustPlatform;
 
+with import <nixpkgs> {};
+
 buildRustPackage rec {
   pname = "racerd";
   version = "2019-03-20";
@@ -19,7 +21,8 @@ buildRustPackage rec {
 
   cargoSha256 = "15894qr0kpp5kivx0p71zmmfhfh8in0ydkvfirxh2r12x0r2jhdd";
 
-  buildInputs = [ makeWrapper ];
+  buildInputs = [ makeWrapper ]
+    ++ (if stdenv.isDarwin then [ darwin.apple_sdk.frameworks.Security ] else []);
 
   RUST_SRC_PATH = rustPlatform.rustcSrc;
 
