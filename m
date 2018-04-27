From: "Yucheng Zhang" <yu@cheng.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inziu-iosevka: remove
Date: Fri, 27 Apr 2018 07:45:56 +0000
Message-ID: <39593.patch.f135610acae3@nixpkgs.nixlore.dev>
In-Reply-To: <39593@nixpkgs.nixlore.dev>
References: <39593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39593/commits/f135610acae39770db5413b0602544018f450299
X-GitHub-Login: ChengCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/inziu-iosevka/default.nix | 33 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 2 files changed, 35 deletions(-)
 delete mode 100644 pkgs/data/fonts/inziu-iosevka/default.nix

diff --git a/pkgs/data/fonts/inziu-iosevka/default.nix b/pkgs/data/fonts/inziu-iosevka/default.nix
deleted file mode 100644
index f76e4cb61df0..000000000000
--- a/pkgs/data/fonts/inziu-iosevka/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchurl, p7zip }:
-
-stdenv.mkDerivation rec {
-  version = "1.13.2";
-  name = "inziu-iosevka-${version}";
-
-  package = fetchurl {
-    url = "http://7xpdnl.dl1.z0.glb.clouddn.com/inziu-iosevka-ttfs-${version}.7z";
-    sha256 = "1i7qqcv1x6s1xkp687wq79zqg9ly6a7l5mnmg1iqgfgcbglgjbaw";
-  };
-
-  nativeBuildInputs = [ p7zip ];
-
-  unpackPhase = ''
-    7z x $package
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Inziu Iosevka font";
-    homepage = https://be5invis.github.io/Iosevka/inziu;
-    # license is clarified here: https://github.com/be5invis/Iosevka/issues/265
-    license = licenses.ofl;
-    maintainers = [ maintainers.ChengCat ];
-    platforms = platforms.all;
-    # large package, mainly i/o bound
-    hydraPlatforms = [];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e07f2374482..b2b766eea59b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14353,8 +14353,6 @@ with pkgs;
 
   input-fonts = callPackage ../data/fonts/input-fonts { };
 
-  inziu-iosevka = callPackage ../data/fonts/inziu-iosevka { };
-
   iosevka = callPackage ../data/fonts/iosevka {
     nodejs = nodejs-8_x;
   };
