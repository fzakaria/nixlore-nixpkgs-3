From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] add OpenRA 20131223
Date: Tue, 25 Mar 2014 11:53:05 +0000
Message-ID: <2030.patch.112cc6adde90@nixpkgs.nixlore.dev>
In-Reply-To: <2030@nixpkgs.nixlore.dev>
References: <2030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2030/commits/112cc6adde90b9a75de966f27a7370dc1bc5a459
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/openra/default.nix   | 39 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/games/openra/default.nix

diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
new file mode 100644
index 000000000000..7901094c0370
--- /dev/null
+++ b/pkgs/games/openra/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, mono, makeWrapper
+, SDL2, freetype, openal, mesa ? null
+}:
+
+let
+  version = "20131223";
+in stdenv.mkDerivation rec {
+  name = "openra-${version}";
+
+  meta = with stdenv.lib; {
+    description = "Real Time Strategy game engine recreates the C&C titles";
+    homepage    = "http://www.open-ra.org/";
+    license     = licenses.gpl3;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ iyzsong ];
+  };
+
+  src = fetchurl {
+    name = "${name}.tar.gz";
+    url = "https://github.com/OpenRA/OpenRA/archive/release-${version}.tar.gz";
+    sha256 = "1gfz6iiccajp86qc7xw5w843bng69k9zplvmipxxbspvr7byhw0c";
+  };
+
+  dontStrip = true;
+
+  nativeBuildInputs = [ mono makeWrapper ];
+
+  preConfigure = ''makeFlags="prefix=$out"'';
+
+  postInstall = with stdenv.lib; let
+    runtime = makeLibraryPath (
+      [ SDL2 freetype openal ] ++ optional SDL2.openglSupport mesa
+    );
+  in ''
+    wrapProgram $out/bin/openra \
+      --prefix PATH : "${mono}/bin" \
+      --prefix LD_LIBRARY_PATH : "${runtime}"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2cf120490b0..aca8b04cf1bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9606,6 +9606,8 @@ let
 
   oilrush = callPackage ../games/oilrush { };
 
+  openra = callPackage ../games/openra { };
+
   openttd = callPackage ../games/openttd {
     zlib = zlibStatic;
   };
