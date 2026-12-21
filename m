From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lilypond-with-fonts: fix darwin fonts
Date: Mon, 21 Dec 2026 22:52:56 +0000
Message-ID: <605748.patch.5f2617cc559f@nixpkgs.nixlore.dev>
In-Reply-To: <605748@nixpkgs.nixlore.dev>
References: <605748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605748/commits/5f2617cc559fdb26a1a119eef04854ebdbeab462
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221225256.ArewEbLCPpW0DB1Lxd6ZmrESpG10J5ObpiQamq-IvAk@z>

---
 .../li/lilypond-with-fonts/package.nix        | 32 ++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/lilypond-with-fonts/package.nix b/pkgs/by-name/li/lilypond-with-fonts/package.nix
index 8c4f2c902a89..77b93c6f606d 100644
--- a/pkgs/by-name/li/lilypond-with-fonts/package.nix
+++ b/pkgs/by-name/li/lilypond-with-fonts/package.nix
@@ -1,9 +1,13 @@
 {
   lib,
   symlinkJoin,
-  makeWrapper,
+  makeBinaryWrapper,
   lilypond,
   openlilylib-fonts,
+  makeFontsConf,
+  stdenvNoCC,
+  extraFonts ? [ ],
+  extraWrapperArgs ? [ ],
 }:
 
 lib.appendToName "with-fonts" (symlinkJoin {
@@ -20,13 +24,25 @@ lib.appendToName "with-fonts" (symlinkJoin {
   # relevant for lilypond-unstable-with-fonts
   ++ (openlilylib-fonts.override { inherit lilypond; }).all;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
-  postBuild = ''
-    for p in $out/bin/*; do
-      wrapProgram "$p" --set LILYPOND_DATADIR "$out/share/lilypond/${lilypond.version}"
-    done
+  postBuild =
+    let
+      wrapperArgs = toString (
+        [
+          "--set LILYPOND_DATADIR $out/share/lilypond/${lilypond.version}"
+        ]
+        ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+          "--set FONTCONFIG_FILE ${makeFontsConf { fontDirectories = extraFonts; }}"
+        ]
+        ++ extraWrapperArgs
+      );
+    in
+    ''
+      for p in $out/bin/*; do
+        wrapProgram "$p" ${wrapperArgs}
+      done
 
-    ln -s ${lilypond.man} $man
-  '';
+      ln -s ${lilypond.man} $man
+    '';
 })
