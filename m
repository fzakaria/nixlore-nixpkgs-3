From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] texlive: dvipng fixup
Date: Mon, 13 May 2019 20:50:59 +0000
Message-ID: <61469.patch.3d5f0ef8d339@nixpkgs.nixlore.dev>
In-Reply-To: <61469@nixpkgs.nixlore.dev>
References: <61469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61469/commits/3d5f0ef8d339bd535af28f5c3c1cf8c1ff53d5eb
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/bin.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 72fa32b158a3..663453f7cfa4 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -268,20 +268,15 @@ dvipng = stdenv.mkDerivation {
 
   inherit (common) src;
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig perl ];
   buildInputs = [ core/*kpathsea*/ zlib libpng freetype gd ghostscript makeWrapper ];
 
-  preConfigure = "cd texk/dvipng";
+  preConfigure = "cd texk/dvipng; patchShebangs .";
 
   configureFlags = common.configureFlags
-    ++ [ "--with-system-kpathsea" "--with-gs=yes" "--disable-debug" ];
+    ++ [ "--with-system-kpathsea" "--with-system-libgs" "--disable-debug" ];
 
   enableParallelBuilding = true;
-
-  # I didn't manage to hardcode gs location by configureFlags
-  postInstall = ''
-    wrapProgram "$out/bin/dvipng" --prefix PATH : '${ghostscript}/bin'
-  '';
 };
 
 
