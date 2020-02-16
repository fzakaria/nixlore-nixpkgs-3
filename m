From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-make: update to new cargo fetcher and fix runCommand
Date: Sun, 16 Feb 2020 05:04:47 +0000
Message-ID: <80248.patch.39bef25bbc64@nixpkgs.nixlore.dev>
In-Reply-To: <80248@nixpkgs.nixlore.dev>
References: <80248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80248/commits/39bef25bbc6478cd6d954e701795e5127ce1645f
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General upgrade as part of #79975; also requires changing the name of the
runCommand to `source`, so that it creates a standard `source` directory that
the cargo lockfile verification expects.
---
 pkgs/development/tools/rust/cargo-make/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-make/default.nix b/pkgs/development/tools/rust/cargo-make/default.nix
index a622a822cfa1..fc9d19fe52c2 100644
--- a/pkgs/development/tools/rust/cargo-make/default.nix
+++ b/pkgs/development/tools/rust/cargo-make/default.nix
@@ -13,22 +13,19 @@ rustPlatform.buildRustPackage rec {
         sha256 = "197r7rlgk8csvq612gz4431vvrvyxhcmfswarsdczp4b94pzaa6h";
       };
     in
-    runCommand "cargo-make-src" {} ''
+    runCommand "source" {} ''
       cp -R ${source} $out
       chmod +w $out
       cp ${./Cargo.lock} $out/Cargo.lock
     '';
 
+  cargoSha256 = "0d0da7x0amxbkcy5fh1kwl0dvqd4krpamys8ad2sfd9jscwd36a9";
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ Security ];
 
-  # Delete this on next update; see #79975 for details
-  legacyCargoFetcher = true;
-
-  cargoSha256 = "02bx8nz8kkr0l8m1b8nfc9576qx9is6s72x4ji3bzwimy76jvx3j";
-
   # Some tests fail because they need network access.
   # However, Travis ensures a proper build.
   # See also:
