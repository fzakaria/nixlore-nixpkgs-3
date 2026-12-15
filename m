From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typesetter: 0.16.8 -> 0.17.0
Date: Tue, 15 Dec 2026 09:03:56 +0000
Message-ID: <602697.patch.3a0b60f5dd41@nixpkgs.nixlore.dev>
In-Reply-To: <602697@nixpkgs.nixlore.dev>
References: <602697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602697/commits/3a0b60f5dd413516a70a280dcd3e3ed5dd336720
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/haydn/typesetter/compare/v0.16.8...v0.17.0
---
 pkgs/by-name/ty/typesetter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typesetter/package.nix b/pkgs/by-name/ty/typesetter/package.nix
index eaabba3b48cc..c1e91aa443dd 100644
--- a/pkgs/by-name/ty/typesetter/package.nix
+++ b/pkgs/by-name/ty/typesetter/package.nix
@@ -31,19 +31,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "typesetter";
-  version = "0.16.8";
+  version = "0.17.0";
   __structuredAttrs = true;
 
   src = fetchFromCodeberg {
     owner = "haydn";
     repo = "typesetter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-biovB5HQ7LdGco+5J5LK9jQPU5wE6U0qgOUB7HCEI3I=";
+    hash = "sha256-lRd4+A5FaGPsHh6bWPfxSAbb+E12Og9UqNex/R3LxQw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-palaxwqWEaN+t2itGjK66CPihKQuGsmt3xoyA+tE1MI=";
+    hash = "sha256-oHMUsvB6TKyMJjNJVzcyjQ2BT0stYDdk3j83KX8leTM=";
   };
 
   # Upstream does not install desktop/MIME files on darwin, so the corresponding post-install hooks
