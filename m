From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Renamed executable to lowercase name
Date: Tue, 12 Mar 2019 00:31:54 +0000
Message-ID: <57474.patch.bea34e7fe4bb@nixpkgs.nixlore.dev>
In-Reply-To: <57474@nixpkgs.nixlore.dev>
References: <57474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57474/commits/bea34e7fe4bb5d3fcced8deb3700ef4835bb1f49
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/hopper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
index bf4096c42a51..7158ea38c04d 100644
--- a/pkgs/development/tools/analysis/hopper/default.nix
+++ b/pkgs/development/tools/analysis/hopper/default.nix
@@ -22,14 +22,14 @@ libbsd.out libffi.out gmpxx.out python27Full.out python27Packages.libxml2 qt5.qt
      mkdir -p $out/bin
      mkdir -p $out/lib
      mkdir -p $out/share
-     cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin
+     cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
      cp -r $sourceRoot/opt/hopper-${rev}/lib $out
      cp -r $sourceRoot/usr/share $out/share
     patchelf \
     --set-interpreter ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 \
-    $out/bin/Hopper
+    $out/bin/hopper
     # Details: https://nixos.wiki/wiki/Qt
-     wrapProgram $out/bin/Hopper \
+     wrapProgram $out/bin/hopper \
     --suffix LD_LIBRARY_PATH : ${ldLibraryPath} \
     --suffix QT_PLUGIN_PATH : ${pkgs.qt5.qtbase}/lib/qt-${pkgs.qt5.qtbase.qtCompatVersion}/plugins
   '';
