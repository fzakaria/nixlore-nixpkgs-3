From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blobmoji: Init at 2019-06-14-Emoji-12
Date: Sun, 28 Jul 2019 16:31:32 +0000
Message-ID: <65507.patch.e886512282c2@nixpkgs.nixlore.dev>
In-Reply-To: <65507@nixpkgs.nixlore.dev>
References: <65507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65507/commits/e886512282c2fcaf45e9c582ffb71c398a7b2824
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/blobmoji/default.nix | 36 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/data/fonts/blobmoji/default.nix

diff --git a/pkgs/data/fonts/blobmoji/default.nix b/pkgs/data/fonts/blobmoji/default.nix
new file mode 100644
index 000000000000..eddd68bd71bb
--- /dev/null
+++ b/pkgs/data/fonts/blobmoji/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, cairo, pngquant, zopfli
+, which, pythonPackages, pkgconfig, imagemagick }: stdenv.mkDerivation rec {
+  pname = "blobmoji";
+  version = "2019-06-14-Emoji-12";
+
+  src = fetchFromGitHub {
+    owner = "C1710";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "19xwjarpn40jyibp7d2g0ss2c9hifrskkig234wdng08gc1p4z84";
+  };
+
+  buildInputs = [ cairo ];
+  nativeBuildInputs = [ cairo pngquant zopfli which pkgconfig imagemagick ]
+                      ++ (with pythonPackages; [ python fonttools nototools ]);
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    sed -i 's,^PNGQUANT :=.*,PNGQUANT := ${pngquant}/bin/pngquant,' Makefile
+    patchShebangs flag_glyph_name.py
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/noto
+    cp NotoColorEmoji.ttf fonts/Blobmoji.ttf $out/share/fonts/noto
+  '';
+
+  meta = with stdenv.lib; {
+    inherit version;
+    description = "Noto Emoji with extended Blob support";
+    homepage = "https://github.com/C1710/blobmoji";
+    license = with licenses; [ ofl asl20 ];
+    platforms = platforms.all;
+    maintainers = with maintainers; [ das_j ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6e7251c7cbe..2d13232fc760 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16303,6 +16303,8 @@ in
 
   bibata-cursors = callPackage ../data/icons/bibata-cursors { };
 
+  blobmoji = callPackage ../data/fonts/blobmoji { };
+
   brise = callPackage ../data/misc/brise { };
 
   inherit (kdeFrameworks) breeze-icons;
