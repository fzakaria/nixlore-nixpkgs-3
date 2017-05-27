From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gnuradio: no longer need qwt fixes on darwin
Date: Sat, 27 May 2017 02:56:02 +0000
Message-ID: <26144.patch.eadc23be8ff7@nixpkgs.nixlore.dev>
In-Reply-To: <26144@nixpkgs.nixlore.dev>
References: <26144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26144/commits/eadc23be8ff734af5ee6d5da3d7af46392927ff6
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnuradio/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
index 6016d12f0c76..beef611e7906 100644
--- a/pkgs/applications/misc/gnuradio/default.nix
+++ b/pkgs/applications/misc/gnuradio/default.nix
@@ -60,12 +60,6 @@ stdenv.mkDerivation rec {
   cmakeFlags =                             
     stdenv.lib.optionals stdenv.isDarwin [ "-DCMAKE_FRAMEWORK_PATH=${qwt}/lib" ];
 
-  postBuild = 
-    stdenv.lib.optionalString stdenv.isDarwin ''
-      echo "Attempting to patch qwt-dependent libs"
-      find . "(" -name "_qtgui_swig.so" -o -name "libgnuradio-qtgui*.dylib" ")" -print -exec install_name_tool -change qwt.framework/Versions/6/qwt ${qwt}/lib/qwt.framework/Versions/6/qwt "{}" ";"
-    '';
-
   # - Ensure we get an interactive backend for matplotlib. If not the gr_plot_*
   #   programs will not display anything. Yes, $MATPLOTLIBRC must point to the
   #   *dirname* where matplotlibrc is located, not the file itself.
