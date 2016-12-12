From: "Andreas Herrmann" <andreash87@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-modules: Fix `png` package
Date: Mon, 12 Dec 2016 10:00:55 +0000
Message-ID: <21092.patch.98fce78cb346@nixpkgs.nixlore.dev>
In-Reply-To: <21092@nixpkgs.nixlore.dev>
References: <21092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21092/commits/98fce78cb3461afa83ac5a11be91bbe32fb97a24
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package requires the `dev` output of `libpng`.
---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5c05973095fd..f168e115de13 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -288,7 +288,7 @@ let
     pbdNCDF4 = [ pkgs.netcdf ];
     pbdPROF = [ pkgs.openmpi ];
     PKI = [ pkgs.openssl ];
-    png = [ pkgs.libpng ];
+    png = [ pkgs.libpng.dev ];
     PopGenome = [ pkgs.zlib ];
     proj4 = [ pkgs.proj ];
     qtbase = [ pkgs.qt4 ];
