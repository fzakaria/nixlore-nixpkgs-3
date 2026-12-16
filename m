From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] verifast: modernize
Date: Wed, 16 Dec 2026 11:55:11 +0000
Message-ID: <603162.patch.3fd1c6308dfc@nixpkgs.nixlore.dev>
In-Reply-To: <603162@nixpkgs.nixlore.dev>
References: <603162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603162/commits/3fd1c6308dfc69e7a832f54e6d9b12004f9cf5e6
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/verifast/package.nix | 141 +++++++++++++--------------
 1 file changed, 70 insertions(+), 71 deletions(-)

diff --git a/pkgs/by-name/ve/verifast/package.nix b/pkgs/by-name/ve/verifast/package.nix
index 9c0df3437742..24ce1e1d8545 100644
--- a/pkgs/by-name/ve/verifast/package.nix
+++ b/pkgs/by-name/ve/verifast/package.nix
@@ -5,88 +5,87 @@
   autoPatchelfHook,
   darwin,
   makeBinaryWrapper,
+  versionCheckHook,
 }:
 
-let
+stdenv.mkDerivation (finalAttrs: {
   pname = "verifast";
   version = "26.10";
-in
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    srcs = {
-      x86_64-linux = fetchurl {
-        url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-linux.tar.gz";
-        hash = "sha256-WtKmWZdFf9WZaif5MQfvflLJDA0StjtuZ/esvHPpDv0=";
-      };
-      aarch64-darwin = fetchurl {
-        url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/${pname}-${finalAttrs.version}-macos-aarch.tar.gz";
-        hash = "sha256-ZVcPyhrKFMU3LE9eD/W15rYyUCHwEfhL2oUXVHcdgsM=";
-      };
-    };
-  in
-  {
-    inherit pname version;
 
-    src =
-      srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  src =
+    finalAttrs.passthru.sources.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  dontConfigure = true;
+  dontStrip = true;
 
-    dontConfigure = true;
-    dontStrip = true;
+  nativeBuildInputs =
+    lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.sigtool
+      makeBinaryWrapper
+    ];
 
-    nativeBuildInputs =
-      lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        darwin.sigtool
-        makeBinaryWrapper
-      ];
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux (lib.getLib stdenv.cc.cc);
 
-    buildInputs = lib.optional stdenv.hostPlatform.isLinux (lib.getLib stdenv.cc.cc);
+  # vf-rust-mir-exporter needs the rustc of the nightly toolchain VeriFast is
+  # built with
+  autoPatchelfIgnoreMissingDeps = [ "librustc_driver-*.so" ];
 
-    # vf-rust-mir-exporter needs the rustc of the nightly toolchain VeriFast is
-    # built with
-    autoPatchelfIgnoreMissingDeps = [ "librustc_driver-*.so" ];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -R bin $out/libexec
+  ''
+  # The IDE needs GTK 2, which is being removed from Nixpkgs
+  + (lib.optionalString stdenv.hostPlatform.isLinux ''
+    rm $out/libexec/{vfide,cargo-vfide,libgtksourceview-2.0.so.0}
+  '')
+  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp -R lib $out/lib
+    install_name_tool -change '@executable_path/../lib/libz3.dylib' $out/lib/libz3.dylib $out/libexec/verifast
 
-    installPhase = ''
-      mkdir -p $out/bin
-      cp -R bin $out/libexec
-    ''
-    # The IDE needs GTK 2, which is being removed from Nixpkgs
-    + (lib.optionalString stdenv.hostPlatform.isLinux ''
-      rm $out/libexec/{vfide,cargo-vfide,libgtksourceview-2.0.so.0}
-    '')
-    + (lib.optionalString stdenv.hostPlatform.isDarwin ''
-      cp -R lib $out/lib
-      install_name_tool -change '@executable_path/../lib/libz3.dylib' $out/lib/libz3.dylib $out/libexec/verifast
+    install_name_tool -change libz3.dylib $out/lib/libz3.dylib $out/libexec/vfide-core
 
-      install_name_tool -change libz3.dylib $out/lib/libz3.dylib $out/libexec/vfide-core
+    for f in $out/libexec/vfide-core $out/lib/*.dylib; do
+        for old in $(otool -L $f | grep -F homebrew | sed -E 's|^[[:space:]]+([^ ]+).*$|\1|g'); do
+            new=$(echo $old | sed -E 's|/opt/homebrew/.+/lib/([^ ]+)|\1|')
+            install_name_tool -change $old $out/lib/$new $f
+            codesign --force -s - $f
+        done
+    done
+  '')
+  + (lib.optionalString stdenv.hostPlatform.isLinux ''
+    ln -s $out/libexec/verifast $out/bin/verifast
+  '')
+  # On darwin, VeriFast looks for its data files (headers, specs, VERSION)
+  # next to the path it is started from, without resolving symlinks
+  + (lib.optionalString stdenv.hostPlatform.isDarwin ''
+    makeBinaryWrapper $out/libexec/verifast $out/bin/verifast
+    makeBinaryWrapper $out/libexec/vfide $out/bin/vfide
+  '');
 
-      for f in $out/libexec/vfide-core $out/lib/*.dylib; do
-          for old in `otool -L $f | fgrep homebrew | sed -E 's|^[[:space:]]+([^ ]+).*$|\1|g'`; do
-              new=`echo $old | sed -E 's|/opt/homebrew/.+/lib/([^ ]+)|\1|'`
-              install_name_tool -change $old $out/lib/$new $f
-              codesign --force -s - $f
-          done
-      done
-    '')
-    + (lib.optionalString stdenv.hostPlatform.isLinux ''
-      ln -s $out/libexec/verifast $out/bin/verifast
-    '')
-    # On darwin, VeriFast looks for its data files (headers, specs, VERSION)
-    # next to the path it is started from, without resolving symlinks
-    + (lib.optionalString stdenv.hostPlatform.isDarwin ''
-      makeBinaryWrapper $out/libexec/verifast $out/bin/verifast
-      makeBinaryWrapper $out/libexec/vfide $out/bin/vfide
-    '');
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
-    meta = {
-      description = "Verification for C and Java programs via separation logic";
-      homepage = "https://people.cs.kuleuven.be/~bart.jacobs/verifast/";
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      license = lib.licenses.mit;
-      platforms = builtins.attrNames srcs;
-      maintainers = [ lib.maintainers.thoughtpolice ];
-      mainProgram = "verifast";
+  passthru.sources = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/verifast-${finalAttrs.version}-linux.tar.gz";
+      hash = "sha256-WtKmWZdFf9WZaif5MQfvflLJDA0StjtuZ/esvHPpDv0=";
     };
-  }
-)
+    aarch64-darwin = fetchurl {
+      url = "https://github.com/verifast/verifast/releases/download/${finalAttrs.version}/verifast-${finalAttrs.version}-macos-aarch.tar.gz";
+      hash = "sha256-ZVcPyhrKFMU3LE9eD/W15rYyUCHwEfhL2oUXVHcdgsM=";
+    };
+  };
+
+  meta = {
+    description = "Verification for C, Rust and Java programs via separation logic";
+    homepage = "https://people.cs.kuleuven.be/~bart.jacobs/verifast/";
+    changelog = "https://github.com/verifast/verifast/releases/tag/${finalAttrs.version}";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.mit;
+    platforms = lib.attrNames finalAttrs.passthru.sources;
+    maintainers = [ lib.maintainers.thoughtpolice ];
+    mainProgram = "verifast";
+  };
+})
