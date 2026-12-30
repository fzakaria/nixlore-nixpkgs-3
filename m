From: "Alejandro Pinar Ruiz" <alejandropinarruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epkowa: fix source downloads
Date: Wed, 30 Dec 2026 09:23:32 +0000
Message-ID: <609352.patch.1226a0c679df@nixpkgs.nixlore.dev>
In-Reply-To: <609352@nixpkgs.nixlore.dev>
References: <609352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609352/commits/1226a0c679dfa5a5941948183728885408cdf811
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epkowa/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ep/epkowa/package.nix b/pkgs/by-name/ep/epkowa/package.nix
index 719e8a89fa8c..b55404da6f2f 100644
--- a/pkgs/by-name/ep/epkowa/package.nix
+++ b/pkgs/by-name/ep/epkowa/package.nix
@@ -38,9 +38,14 @@ let
 
     src = fetchurl {
       urls = [
-        "http://support.epson.net/linux/src/scanner/iscan/iscan-data_${version}.tar.gz"
+        "https://support.epson.net/linux/src/scanner/iscan/iscan-data_${version}.tar.gz"
         "https://web.archive.org/web/http://support.epson.net/linux/src/scanner/iscan/iscan-data_${version}.tar.gz"
       ];
+      # Avoids HTTP 403
+      curlOptsList = [
+        "--user-agent"
+        "Firefox"
+      ];
       sha256 = "092qhlnjjgz11ifx6mng7mz20i44gc0nlccrbmw18xr5hipbqqka";
     };
 
@@ -57,9 +62,14 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     urls = [
-      "http://support.epson.net/linux/src/scanner/iscan/iscan_${version}.tar.gz"
+      "https://support.epson.net/linux/src/scanner/iscan/iscan_${version}.tar.gz"
       "https://web.archive.org/web/http://support.epson.net/linux/src/scanner/iscan/iscan_${version}.tar.gz"
     ];
+    # Avoids HTTP 403
+    curlOptsList = [
+      "--user-agent"
+      "Firefox"
+    ];
     sha256 = "1ma76jj0k3bz0fy06fiyl4di4y77rcryb0mwjmzs5ms2vq9rjysr";
   };
 
