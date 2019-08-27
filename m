From: "marius851000" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] classicube: init at 1.0.7
Date: Tue, 27 Aug 2019 14:51:41 +0000
Message-ID: <67569.patch.6530842e5612@nixpkgs.nixlore.dev>
In-Reply-To: <67569@nixpkgs.nixlore.dev>
References: <67569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67569/commits/6530842e5612ba22a4668ef16ff6c08070d3b51a
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/classicube/default.nix      | 57 ++++++++++++++++++++++++++
 pkgs/games/classicube/font-patch.patch | 33 +++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 3 files changed, 92 insertions(+)
 create mode 100644 pkgs/games/classicube/default.nix
 create mode 100644 pkgs/games/classicube/font-patch.patch

diff --git a/pkgs/games/classicube/default.nix b/pkgs/games/classicube/default.nix
new file mode 100644
index 000000000000..fcccc8d7dc12
--- /dev/null
+++ b/pkgs/games/classicube/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchFromGitHub, curl, libX11, libGL, openal, dos2unix, liberation-sans-narrow, bash }:
+
+stdenv.mkDerivation rec {
+  pname = "ClassiCube";
+  version = "1.0.7";
+
+  src = fetchFromGitHub {
+    owner = "UnknownShadow200";
+    repo = pname;
+    rev = version;
+    sha256 = "1ivxf5ffar9fxnri6xrdk5b77b483hvbjd8d6sifafslpxk3l1r1";
+  };
+
+  nativeBuildInputs = [ dos2unix ];
+
+  postUnpack = ''
+    sourceRoot=$sourceRoot/src
+  '';
+
+  prePatch = ''
+    dos2unix Platform.c
+  '';
+
+  patches = [ ./font-patch.patch ];
+
+  font = "${liberation-sans-narrow}/share/fonts/truetype/LiberationSansNarrow-Regular.ttf";
+
+  postPatch = ''
+    substituteInPlace Platform.c --replace %fontdir% ${font}
+    substituteInPlace Makefile --replace JOBS=1 JOBS=${ if enableParallelBuilding then "$NIX_BUILD_CORES" else "1"}
+  '';
+
+  buildInputs = [ curl libX11 libGL openal ];
+
+  #We need to copy the game in a writable folder, as it use it's installasion folder to save data
+  #TODO: rather patch the function Process_RawGetExePath
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ClassiCube $out/bin/.ClassiCube
+    echo "#!${bash}/bin/bash
+      mkdir -p ~/.ClassiCube
+      rm -f ~/.ClassiCube/ClassiCubeBin
+      cp $out/bin/.ClassiCube ~/.ClassiCube/ClassiCubeBin
+      ~/.ClassiCube/ClassiCubeBin
+      rm -f ~/.ClassiCube/ClassiCubeBin" > $out/bin/ClassiCube
+    chmod +x $out/bin/ClassiCube
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Custom Minecraft Classic and ClassiCube client written in C";
+    homepage = https://classicube.net;
+    maintainers = with maintainers; [ marius851000 ];
+    license = licenses.free;
+  };
+}
diff --git a/pkgs/games/classicube/font-patch.patch b/pkgs/games/classicube/font-patch.patch
new file mode 100644
index 000000000000..c8e4584282b4
--- /dev/null
+++ b/pkgs/games/classicube/font-patch.patch
@@ -0,0 +1,33 @@
+diff --git a/Platform.c b/Platform.c
+index 1b20b98..6405b8b 100644
+--- a/Platform.c
++++ b/Platform.c
+
+@@ -986,14 +986,10 @@ static String Font_LookupOf(const String* fontName, const char type) {
+ }
+
+ String Font_Lookup(const String* fontName, int style) {
+-	String path;
+ 	if (!font_list.entries.count) Font_Init();
+-	path = String_Empty;
+-
+-	if (style & FONT_STYLE_BOLD)   path = Font_LookupOf(fontName, 'B');
+-	if (style & FONT_STYLE_ITALIC) path = Font_LookupOf(fontName, 'I');
+
+-	return path.length ? path : Font_LookupOf(fontName, 'R');
++	static const String path = String_FromConst("%fontdir%");
++	return path;
+ }
+
+ ReturnCode Font_Make(FontDesc* desc, const String* fontName, int size, int style) {
+@@ -1331,10 +1327,6 @@ static void Font_Init(void) {
+ 	if (err) Logger_Abort2(err, "Failed to init freetype");
+ 	FT_Add_Default_Modules(ft_lib);
+
+-	if (!File_Exists(&cachePath)) {
+-		Window_ShowDialog("One time load", "Initialising font cache, this can take several seconds.");
+-	}
+-
+ 	EntryList_Init(&font_list, FONT_CACHE_FILE, '=');
+ 	for (i = 0; i < Array_Elems(dirs); i++) {
+ 		Directory_Enum(&dirs[i], NULL, Font_DirCallback);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 267cbcc5bca0..1ab1ac3fdb7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21894,6 +21894,8 @@ in
 
   ckan = callPackage ../games/ckan { };
 
+  classicube = callPackage ../games/classicube {};
+
   cockatrice = libsForQt5.callPackage ../games/cockatrice {  };
 
   commandergenius = callPackage ../games/commandergenius { };
