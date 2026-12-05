From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/68] rPackages.gdscloud: add missing build inputs
Date: Sat, 05 Dec 2026 20:29:22 +0000
Message-ID: <598093.patch.5ec58e63b82f@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/5ec58e63b82f78af09a46176989e931e97ea6bc5
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202922.3t_Z5ROH6qpbyaLXSdU1qPEQYvtg3skNU5CzavoYqcE@z>

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 675764b5ebe1..5ee6ab90e111 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -797,6 +797,7 @@ let
       pkg-config
       gdal # for gdal-config
     ];
+    gdscloud = [ pkgs.curl ];
     gdtools = [ pkgs.pkg-config ];
     gert = [ pkgs.pkg-config ];
     gglinedensity = [ pkgs.cargo ];
@@ -1603,6 +1604,10 @@ let
       sqlite
     ];
     gdalraster = [ pkgs.proj ];
+    gdscloud = with pkgs; [
+      curl
+      openssl
+    ];
     gdtools =
       with pkgs;
       [
