From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/72] rPackages.tokr: fix build
Date: Sat, 05 Dec 2026 20:28:34 +0000
Message-ID: <598093.patch.c64fe1944661@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/c64fe1944661b6356385ef06c6bf7f3815472a2f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202834.7W7I2O_kKpCoULrcTpNdnOxGQF559wXm1yWmpgjLSxI@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 724cefa13bf4..76c600c35381 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1106,6 +1106,10 @@ let
       cargo
       rustc
     ];
+    tokr = with pkgs; [
+      cargo
+      rustc
+    ];
     tomledit = with pkgs; [
       cargo
       rustc
