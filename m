From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.gdscloud: add missing build inputs
Date: Mon, 14 Dec 2026 21:15:43 +0000
Message-ID: <602494.patch.d792f8ae93f1@nixpkgs.nixlore.dev>
In-Reply-To: <602494@nixpkgs.nixlore.dev>
References: <602494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602494/commits/d792f8ae93f16d8282c282d89079bdbe402ffb19
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f992bde43a71..770b969f364a 100644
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
