From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/68] R: use environment variables for compiler location
Date: Sat, 05 Dec 2026 20:28:16 +0000
Message-ID: <598093.patch.058058d5aabf@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/058058d5aabf1793685b39a27d0deb68bbe59797
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202816.ajp022SG3rC2fnQgyeabbWsjHq5-pqUYVthXJozzj9o@z>

---
 pkgs/by-name/r/R/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index c604331346bf..73691c55d415 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -165,10 +165,10 @@ stdenv.mkDerivation (finalAttrs: {
   # Absolute paths, so that R CMD INSTALL finds these tools in R's closure at run time.
   preConfigure = ''
     configureFlags+=(
-      AR=$(type -p ar)
-      CC=$(type -p cc)
-      CXX=$(type -p c++)
-      RANLIB=$(type -p ranlib)
+      AR=$(type -p $AR)
+      CC=$(type -p $CC)
+      CXX=$(type -p $CXX)
+      RANLIB=$(type -p $RANLIB)
     )
     echo >>etc/Renviron.in 'TCLLIBPATH="${tk}/lib ''${TCLLIBPATH}"'
     echo >>etc/Renviron.in 'TZDIR=${tzdata}/share/zoneinfo'
