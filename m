From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/68] rPackages.cppRouting: fix build
Date: Sat, 05 Dec 2026 20:28:20 +0000
Message-ID: <598093.patch.ef79810117f9@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/ef79810117f9d2110fb7d4d0bd9d92a3c2644d79
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202820.VA_KwJ-qRq3ssLpTvg3BYDKqZcRLw-HNB1nCagahWhE@z>

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index beef94b4b87c..6e57ad0fdf70 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1463,6 +1463,7 @@ let
       libjpeg
       zlib
     ];
+    cppRouting = [ pkgs.zlib ];
     crandep = [ pkgs.gsl ];
     csaw = with pkgs; [
       zlib
