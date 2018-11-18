From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perlPackages.Imager: fix build inputs
Date: Sun, 18 Nov 2018 19:33:26 +0000
Message-ID: <50620.patch.c69c4cdf1daa@nixpkgs.nixlore.dev>
In-Reply-To: <50620@nixpkgs.nixlore.dev>
References: <50620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50620/commits/c69c4cdf1daad8623fea23b9a029a4e10af45712
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3dfd4069418c..96a4a3cb224d 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7521,9 +7521,7 @@ let
       url = "mirror://cpan/authors/id/T/TO/TONYC/${name}.tar.gz";
       sha256 = "c1e434a4de6250e3b229aa74aa653e56c38f981864f71a975366c50559c9d52b";
     };
-
-    buildInputs = [ pkgs.libpng pkgs.libjpeg pkgs.freetype pkgs.libpng pkgs.fontconfig ExtUtilsPkgConfig ];
-
+    buildInputs = [ ExtUtilsPkgConfig pkgs.freetype pkgs.fontconfig pkgs.libjpeg pkgs.libpng ];
     makeMakerFlags = "--incpath ${pkgs.libjpeg.dev}/include --libpath ${pkgs.libjpeg.out}/lib --incpath ${pkgs.libpng.dev}/include --libpath ${pkgs.libpng.out}/lib";
     meta = {
       homepage = http://imager.perl.org/;
