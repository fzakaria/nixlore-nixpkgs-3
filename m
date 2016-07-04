From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Unicode-Normalize: 1.19 -> 1.25
Date: Mon, 04 Jul 2016 09:22:56 +0000
Message-ID: <16692.patch.baa8d0989f73@nixpkgs.nixlore.dev>
In-Reply-To: <16692@nixpkgs.nixlore.dev>
References: <16692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16692/commits/baa8d0989f738a2d03360794e50c5f7272a934ca
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index def397a3e180..59b23741af60 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -13809,12 +13809,13 @@ let self = _self // overrides; _self = with self; {
   };
 
   UnicodeNormalize = buildPerlPackage {
-    name = "Unicode-Normalize-1.19";
+    name = "Unicode-Normalize-1.25";
     src = fetchurl {
-      url = mirror://cpan/authors/id/S/SA/SADAHIRO/Unicode-Normalize-1.19.tar.gz;
-      sha256 = "ab16467692cb78ced706fb7bee4145ac09d9f14d9eed92be4a305de3172ce6c4";
+      url = mirror://cpan/authors/id/K/KH/KHW/Unicode-Normalize-1.25.tar.gz;
+      sha256 = "0v04bcyjfcfap4kfpc8q3ikq3j7s68nym4ckw3iasmmksdskmcq0";
     };
     meta = {
+      maintainers = [ maintainers.vrthra ];
       description = "Unicode Normalization Forms";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
     };
