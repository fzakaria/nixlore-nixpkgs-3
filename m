From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xlife: 6.7.5 -> 6.7.6
Date: Tue, 15 Dec 2026 02:52:40 +0000
Message-ID: <602615.patch.1931a40b15a8@nixpkgs.nixlore.dev>
In-Reply-To: <602615@nixpkgs.nixlore.dev>
References: <602615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602615/commits/1931a40b15a8e8833b5d7cc3f16082b60807716e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xl/xlife/package.nix | 58 +++++++++++++++++++++++++------
 1 file changed, 48 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/xl/xlife/package.nix b/pkgs/by-name/xl/xlife/package.nix
index 40fc03671927..b2d88068415c 100644
--- a/pkgs/by-name/xl/xlife/package.nix
+++ b/pkgs/by-name/xl/xlife/package.nix
@@ -1,39 +1,77 @@
 {
   lib,
   stdenv,
-  fetchsvn,
+  fetchurl,
   libx11,
   imake,
   gccmakedep,
+  gawk,
+  installShellFiles,
+  directoryListingUpdater,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xlife";
-  version = "6.7.5";
+  version = "6.7.6";
 
-  src = fetchsvn {
-    url = "https://svn.code.sf.net/p/xlife-cal/xlife/trunk";
-    rev = "365";
-    sha256 = "1gadlcp32s179kd7ypxr8cymd6s060p6z4c2vnx94i8bmiw3nn8h";
+  src = fetchurl {
+    url = "http://litwr2.atspace.eu/xlife/xlife-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-qdQqJEG7Kw+C9Sna6skYLujLbymkB0jS7qeRrFfdCeE=";
   };
 
+  sourceRoot = "xlife-6.7";
+
+  # The tarball holds the 6.7 sources and one patch per later release
+  prePatch = ''
+    patch -p1 < ../xlife6.7to6.7.1.patch
+    patch -p1 < ../xlife6.7.1to6.7.2.patch
+    patch -p1 < ../xlife6.7.2to6.7.3.patch
+    patch -p1 < ../xlife6.7.3to6.7.4.patch
+    patch -p1 < ../xlife6.7.4to6.7.5.patch
+    patch -p1 < ../xlife6.7.5to6.7.6.patch
+  '';
+
+  postPatch = ''
+    substituteInPlace Imakefile \
+      --replace-fail /usr/share/xlife $out/share/xlife
+    substituteInPlace table2r \
+      --replace-fail GAWKPATH ${lib.getExe gawk}
+  '';
+
   nativeBuildInputs = [
     imake
     gccmakedep
+    installShellFiles
   ];
   buildInputs = [ libx11 ];
 
   hardeningDisable = [ "format" ];
+  # Old C with gnu89 inline semantics (fb_ins)
+  env.NIX_CFLAGS_COMPILE = "-std=gnu89";
+
   installPhase = ''
-    install -Dm755 xlife -t $out/bin
-    install -Dm755 lifeconv -t $out/bin
+    runHook preInstall
+
+    install -Dm755 xlife gen-multirules table2r -t $out/bin
+    ln -s xlife $out/bin/lifeconv
+    installManPage --name xlife.6 xlife.man
+    ln -s xlife.6 $out/share/man/man6/lifeconv.6
+    mkdir -p $out/share/xlife
+    cp -R patterns $out/share/xlife
+
+    runHook postInstall
   '';
 
+  passthru.updateScript = directoryListingUpdater {
+    url = "http://litwr2.atspace.eu/xlife.php";
+  };
+
   meta = {
     homepage = "http://litwr2.atspace.eu/xlife.php";
     description = "Conway's Game of Life and other cellular automata, for X";
     license = lib.licenses.hpndSellVariant;
     maintainers = with lib.maintainers; [ djanatyn ];
+    mainProgram = "xlife";
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
