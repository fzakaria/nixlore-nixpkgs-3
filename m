From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harfbuzzFull: fix CoreText support
Date: Sun, 18 Nov 2018 16:21:55 +0000
Message-ID: <50608.patch.707b14e8a57c@nixpkgs.nixlore.dev>
In-Reply-To: <50608@nixpkgs.nixlore.dev>
References: <50608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50608/commits/707b14e8a57c2543eefad4246182692fbca618b6
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When harfbuzz is built with ICU, it needs to be built from a non-ICU
harfbuzz. For CoreText to work with the ICU build, it needs to have been
enabled on the non-ICU one, as well as the ICU one. This means that we
can't just use the standard `harfbuzz` from nixpkgs. Instead, call our
builder twice - once for the non-ICU version, then once for the ICU
version, to ensure the build options between the two are identical
(other than `withIcu`).
---
 .../libraries/harfbuzz/default.nix            | 111 ++++++++++--------
 1 file changed, 60 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
index 130bc6f97bf0..48a7072fde64 100644
--- a/pkgs/development/libraries/harfbuzz/default.nix
+++ b/pkgs/development/libraries/harfbuzz/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, pkgconfig, glib, freetype, cairo, libintl
-, icu, graphite2, harfbuzz # The icu variant uses and propagates the non-icu one.
+{ stdenv, lib, fetchurl, pkgconfig, glib, freetype, cairo, libintl
+, icu, graphite2
 , ApplicationServices, CoreText
 , withCoreText ? false
 , withIcu ? false # recommended by upstream as default, but most don't needed and it's big
@@ -8,64 +8,73 @@
 }:
 
 let
+  inherit (lib) optional optionals optionalString;
+
   version = "1.9.0";
-  inherit (stdenv.lib) optional optionals optionalString;
-in
 
-stdenv.mkDerivation {
-  name = "harfbuzz${optionalString withIcu "-icu"}-${version}";
+  # The ICU build propagates the non-ICU one.
+  # We do it this way to make sure all parameters apart from withIcu are the
+  # same.
+  harfbuzzWithoutIcu = mkHarfbuzz { withIcu = false; };
+
+  mkHarfbuzz =
+    { withIcu }:
+    stdenv.mkDerivation {
+      name = "harfbuzz${optionalString withIcu "-icu"}-${version}";
+
+      src = fetchurl {
+        url = "https://www.freedesktop.org/software/harfbuzz/release/harfbuzz-${version}.tar.bz2";
+        sha256 = "004b4j812wgfv8pmcypyrlwrjfa6149lwpz5df6rnm5cy0msdv0i";
+      };
 
-  src = fetchurl {
-    url = "https://www.freedesktop.org/software/harfbuzz/release/harfbuzz-${version}.tar.bz2";
-    sha256 = "004b4j812wgfv8pmcypyrlwrjfa6149lwpz5df6rnm5cy0msdv0i";
-  };
+      postPatch = ''
+        patchShebangs src/gen-def.py
+        patchShebangs test
+      '';
 
-  postPatch = ''
-    patchShebangs src/gen-def.py
-    patchShebangs test
-  '';
+      outputs = [ "out" "dev" ];
+      outputBin = "dev";
 
-  outputs = [ "out" "dev" ];
-  outputBin = "dev";
+      configureFlags = [
+        # not auto-detected by default
+        "--with-graphite2=${if withGraphite2 then "yes" else "no"}"
+        "--with-icu=${if withIcu then "yes" else "no"}"
+      ]
+        ++ optional withCoreText "--with-coretext=yes";
 
-  configureFlags = [
-    # not auto-detected by default
-    "--with-graphite2=${if withGraphite2 then "yes" else "no"}"
-    "--with-icu=${if withIcu then "yes" else "no"}"
-  ]
-    ++ stdenv.lib.optional withCoreText "--with-coretext=yes";
+      nativeBuildInputs = [ pkgconfig libintl ];
 
-  nativeBuildInputs = [ pkgconfig libintl ];
+      buildInputs = [ glib freetype cairo ] # recommended by upstream
+        ++ optionals withCoreText [ ApplicationServices CoreText ];
 
-  buildInputs = [ glib freetype cairo ] # recommended by upstream
-    ++ stdenv.lib.optionals withCoreText [ ApplicationServices CoreText ];
+      propagatedBuildInputs = []
+        ++ optional withGraphite2 graphite2
+        ++ optionals withIcu [ icu harfbuzzWithoutIcu ];
 
-  propagatedBuildInputs = []
-    ++ optional withGraphite2 graphite2
-    ++ optionals withIcu [ icu harfbuzz ];
+      checkInputs = [ python ];
+      doInstallCheck = false; # fails, probably a bug
 
-  checkInputs = [ python ];
-  doInstallCheck = false; # fails, probably a bug
+      # Slightly hacky; some pkgs expect them in a single directory.
+      postInstall = optionalString withIcu ''
+        rm "$out"/lib/libharfbuzz.* "$dev/lib/pkgconfig/harfbuzz.pc"
+        ln -s {'${harfbuzzWithoutIcu.out}',"$out"}/lib/libharfbuzz.la
+        ln -s {'${harfbuzzWithoutIcu.dev}',"$dev"}/lib/pkgconfig/harfbuzz.pc
+        ${optionalString stdenv.isDarwin ''
+          ln -s {'${harfbuzzWithoutIcu.out}',"$out"}/lib/libharfbuzz.dylib
+          ln -s {'${harfbuzzWithoutIcu.out}',"$out"}/lib/libharfbuzz.0.dylib
+        ''}
+      '';
 
-  # Slightly hacky; some pkgs expect them in a single directory.
-  postInstall = optionalString withIcu ''
-    rm "$out"/lib/libharfbuzz.* "$dev/lib/pkgconfig/harfbuzz.pc"
-    ln -s {'${harfbuzz.out}',"$out"}/lib/libharfbuzz.la
-    ln -s {'${harfbuzz.dev}',"$dev"}/lib/pkgconfig/harfbuzz.pc
-    ${optionalString stdenv.isDarwin ''
-      ln -s {'${harfbuzz.out}',"$out"}/lib/libharfbuzz.dylib
-      ln -s {'${harfbuzz.out}',"$out"}/lib/libharfbuzz.0.dylib
-    ''}
-  '';
+      meta = with lib; {
+        description = "An OpenType text shaping engine";
+        homepage = http://www.freedesktop.org/wiki/Software/HarfBuzz;
+        downloadPage = "https://www.freedesktop.org/software/harfbuzz/release/";
+        maintainers = [ maintainers.eelco ];
+        license = licenses.mit;
+        platforms = with platforms; linux ++ darwin;
+        inherit version;
+        updateWalker = true;
+      };
+    };
 
-  meta = with stdenv.lib; {
-    description = "An OpenType text shaping engine";
-    homepage = http://www.freedesktop.org/wiki/Software/HarfBuzz;
-    downloadPage = "https://www.freedesktop.org/software/harfbuzz/release/";
-    maintainers = [ maintainers.eelco ];
-    license = licenses.mit;
-    platforms = with platforms; linux ++ darwin;
-    inherit version;
-    updateWalker = true;
-  };
-}
+in mkHarfbuzz { inherit withIcu; }
