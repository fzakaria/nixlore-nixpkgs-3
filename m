From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/68] rPackages.sundialr: fix build
Date: Sat, 05 Dec 2026 20:28:44 +0000
Message-ID: <598093.patch.b241e991bd26@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/b241e991bd2691693d2eaf04f697c61a4b86821e
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202844.oLxt4aOggdHgz7SLB_yxWFsZXhbYox6FN6tizAPLVcE@z>

---
 pkgs/development/r-modules/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3d48c1ce5658..596c6aa86416 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1090,7 +1090,11 @@ let
     string2path = [ pkgs.cargo ];
     stringfish = [ pkgs.pkg-config ];
     stringi = [ pkgs.pkg-config ];
-    sundialr = [ pkgs.cmake ];
+    sundialr = with pkgs; [
+      cmake
+      perl
+      which
+    ];
     survSNP = [ pkgs.gsl ]; # for gsl-config
     surveyvoi = [ pkgs.pkg-config ];
     symbolicQspray = [ pkgs.pkg-config ];
