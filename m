From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Update hasklig font from 0.4 to 0.9
Date: Tue, 28 Jun 2016 03:36:17 +0000
Message-ID: <16566.patch.196237fc53d2@nixpkgs.nixlore.dev>
In-Reply-To: <16566@nixpkgs.nixlore.dev>
References: <16566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16566/commits/196237fc53d2ecfcf5914b4048c4c97e9a3fac6b
X-GitHub-Login: PlasmaShift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/hasklig/default.nix            | 6 +++---
 pkgs/tools/typesetting/tex/texlive/default.nix | 1 +
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/hasklig/default.nix b/pkgs/data/fonts/hasklig/default.nix
index d2de6f63be3a..0f2dd7bb37e8 100644
--- a/pkgs/data/fonts/hasklig/default.nix
+++ b/pkgs/data/fonts/hasklig/default.nix
@@ -1,11 +1,11 @@
 {stdenv, fetchurl, unzip}:
 
 stdenv.mkDerivation {
-  name = "hasklig-0.4";
+  name = "hasklig-0.9";
 
   src = fetchurl {
-    url = "https://github.com/i-tu/Hasklig/releases/download/0.4/Hasklig-0.4.zip";
-    sha256 = "14j0zfapw6s6x5psp1rvx2i59rxdwb1jgwfgfhzhypr22qy40xi8";
+    url = "https://github.com/i-tu/Hasklig/releases/download/0.9/Hasklig-0.9.zip";
+    sha256 = "0rav55f6j1b8pqjgwvw52b92j2m630ampamlsiiym2xf684wnw2d";
   };
 
   buildInputs = [ unzip ];
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 6baaf12b8572..3a93c6445a72 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -156,5 +156,6 @@ rec {
     maintainers = with maintainers; [ lovek323 raskin jwiegley ];
     platforms   = platforms.unix;
     hydraPlatforms = [];
+    broken = true; # https://github.com/NixOS/nixpkgs/issues/14807
   };
 }
