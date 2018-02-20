From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pijul: 0.8.0 -> 0.8.3
Date: Tue, 20 Feb 2018 16:46:39 +0000
Message-ID: <35225.patch.f68622e94aeb@nixpkgs.nixlore.dev>
In-Reply-To: <35225@nixpkgs.nixlore.dev>
References: <35225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35225/commits/f68622e94aeb075ffa5127a7ddc88a6181a44253
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/pijul/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
index 1a8fe6f5fe5c..1719d91a2937 100644
--- a/pkgs/applications/version-management/pijul/default.nix
+++ b/pkgs/applications/version-management/pijul/default.nix
@@ -4,13 +4,17 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "pijul-${version}";
-  version = "0.8.0";
+  version = "0.8.3";
 
   src = fetchurl {
     url = "https://pijul.org/releases/${name}.tar.gz";
-    sha256 = "00pi03yp2bgnjpsz2hgaapxfw2i4idbjqc88cagpvn4yr1612wqx";
+    sha256 = "1xnl22gd9085q9a095z692pfz9zxg26bii5h64vraqlxmsirrvs5";
   };
 
+  preBuild = ''
+    cargo update
+  '';
+
   sourceRoot = "${name}/pijul";
 
   buildInputs = stdenv.lib.optionals stdenv.isDarwin
@@ -18,7 +22,7 @@ buildRustPackage rec {
 
   doCheck = false;
 
-  cargoSha256 = "1cnr08qbpia3336l37k1jli20d7kwnrw2gys8s9mg271cb4vdx03";
+  cargoSha256 = "1h3p1f4v84kdwdjyslmijdxcbf1sdm58hllfssh4875ghws12g40";
 
   meta = with stdenv.lib; {
     description = "A distributed version control system";
