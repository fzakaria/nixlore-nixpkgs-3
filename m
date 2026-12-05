From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/68] rPackages.glpsol: fix build
Date: Sat, 05 Dec 2026 20:28:52 +0000
Message-ID: <598093.patch.e1597762928b@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/e1597762928b8ed8bf3110859c273fc2efba9502
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202852.9UVESW-zDiheONW8BXtr6IlSmI1Pb4umxaUoWd0n3kk@z>

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f32d322ce4a1..8fc9d3b73129 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -806,6 +806,7 @@ let
     ];
     git2r = [ pkgs.pkg-config ];
     glpkAPI = [ pkgs.glpk ]; # detects prefix from glpsol binary
+    glpsol = [ pkgs.pkg-config ];
     gridmicrotex = [ pkgs.pkg-config ];
     gsl = [ pkgs.gsl ]; # for gsl-config
     gslnls = [ pkgs.gsl ]; # for gsl-config
@@ -1607,6 +1608,10 @@ let
     ggiraph = [ pkgs.libpng ];
     git2r = [ pkgs.libgit2 ];
     glpkAPI = [ pkgs.gmp ];
+    glpsol = with pkgs; [
+      glpk
+      gmp
+    ];
     gmapR = [ pkgs.zlib ];
     gmp = [ pkgs.gmp ];
     gpg = [ pkgs.gpgme ];
