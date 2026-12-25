From: "AtilaSaraiva" <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wolframscript: removing mcc binary as it is not provided anymore, and symlinking the icons
Date: Fri, 25 Dec 2026 04:53:19 +0000
Message-ID: <607126.patch.801369d247cb@nixpkgs.nixlore.dev>
In-Reply-To: <607126@nixpkgs.nixlore.dev>
References: <607126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607126/commits/801369d247cb78dbeba2c560d77d41f043959ccb
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wolfram-engine/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/wolfram-engine/package.nix b/pkgs/by-name/wo/wolfram-engine/package.nix
index 0dcd79b98ea8..6601afbd73a6 100644
--- a/pkgs/by-name/wo/wolfram-engine/package.nix
+++ b/pkgs/by-name/wo/wolfram-engine/package.nix
@@ -125,9 +125,12 @@ stdenv.mkDerivation rec {
 
     ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/${dirName} -silent
 
+    # The installer symlinks some executables into $out/bin; replace them with wrappers below
+    rm -f $out/bin/*
+
     # Fix library paths
     cd $out/libexec/${dirName}/Executables
-    for path in MathKernel math mcc wolfram; do
+    for path in MathKernel math wolfram; do
       makeWrapper $out/libexec/${dirName}/Executables/$path $out/bin/$path --set LD_LIBRARY_PATH "${zlib}/lib:${lib.getLib stdenv.cc.cc}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}"
     done
 
@@ -147,6 +150,11 @@ stdenv.mkDerivation rec {
       makeWrapper $out/libexec/${dirName}/Executables/$path $out/bin/$path
     done
 
+    # Icons are versioned since 15.0; keep the unversioned names for consumers
+    for icon in $out/share/icons/hicolor/*/apps/wolfram-wolframlanguage-*.png; do
+      ln -s "$(basename "$icon")" "$(dirname "$icon")/wolfram-wolframlanguage.png"
+    done
+
     # Install man pages
     installManPage $out/libexec/${dirName}/SystemFiles/SystemDocumentation/Unix/*
   '';
