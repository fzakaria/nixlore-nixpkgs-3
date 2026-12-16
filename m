From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xremap: 0.15.20 -> 0.15.21
Date: Wed, 16 Dec 2026 07:33:48 +0000
Message-ID: <603093.patch.e0f5a2ffbf87@nixpkgs.nixlore.dev>
In-Reply-To: <603093@nixpkgs.nixlore.dev>
References: <603093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603093/commits/e0f5a2ffbf879c4f3f1afce25dfeb9f603199fd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xremap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
index cd19174674ce..2506c07d03df 100644
--- a/pkgs/by-name/xr/xremap/package.nix
+++ b/pkgs/by-name/xr/xremap/package.nix
@@ -68,13 +68,13 @@ assert (
 );
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xremap${variant.suffix or ""}";
-  version = "0.15.20";
+  version = "0.15.21";
 
   src = fetchFromGitHub {
     owner = "xremap";
     repo = "xremap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZrHoxnm5R2dtxvIGlG49PW+pKlY5/dcVPcKfpratvGE=";
+    hash = "sha256-minzYC8jmC8zartB6JAFjwAZQdYcuvLCpNwO+YtdCRw=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildNoDefaultFeatures = true;
   buildFeatures = variant.features;
 
-  cargoHash = "sha256-p8EMQ98uqzTVHYkMr5Zt7QzQP+aUzk7UeUhcOHFB6tM=";
+  cargoHash = "sha256-sEx13d71Ru04QSAUfhltkyc0Xo1ZsKPET3LOZBYQQgk=";
 
   passthru = lib.mapAttrs (name: lib.const (xremap.override { withVariant = name; })) variants;
 
