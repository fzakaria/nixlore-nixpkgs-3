From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/68] rPackages.relm: fix build
Date: Sat, 05 Dec 2026 20:28:33 +0000
Message-ID: <598093.patch.1b67d11387a8@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/1b67d11387a869a8041f458c2a66afaa98f1bd4a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202833.n5IV6EtiCwpc0BXV0gIn5pUQNYj02Jx6I7HQC-CA1jI@z>

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..724cefa13bf4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -966,6 +966,12 @@ let
     ];
     rcontroll = [ pkgs.gsl ]; # for gsl-config
     redux = [ pkgs.pkg-config ];
+    relm = with pkgs; [
+      cargo
+      cmake
+      rustc
+      which
+    ];
     reprex = [ pkgs.which ];
     resultant = [ pkgs.pkg-config ];
     rgdal = [ pkgs.gdal ]; # for gdal-config
