From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] lixPackageSets.*.lix: remove trivial conditionals
Date: Tue, 15 Dec 2026 22:23:41 +0000
Message-ID: <602979.patch.48c54e780301@nixpkgs.nixlore.dev>
In-Reply-To: <602979@nixpkgs.nixlore.dev>
References: <602979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602979/commits/48c54e7803015e34a66d4f648ac1dbf8da07ab32
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222341.tMP2WpZ8kSX_OoIGDNdkCmxckBqJzp7fhmcREtaxi3s@z>

---
 .../package-management/lix/common-lix.nix     | 96 ++++---------------
 1 file changed, 21 insertions(+), 75 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index ed1cbe2540cc..3acae0b29d6a 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -92,7 +92,7 @@ assert lib.assertMsg (
   libseccomp,
   pastaFod ? lib.meta.availableOn stdenv.hostPlatform passt,
   passt,
-  withPlugins ? lib.versionAtLeast version "2.95" && !enableStatic,
+  withPlugins ? !enableStatic,
 
   confDir,
   stateDir,
@@ -211,7 +211,6 @@ stdenv.mkDerivation (finalAttrs: {
         p.python-frontmatter
         p.pycapnp
       ]
-      ++ lib.optionals (lib.versionOlder version "2.94") [ p.toml ]
       ++ lib.optionals finalAttrs.doInstallCheck [
         p.aiohttp
         p.pytest
@@ -245,6 +244,7 @@ stdenv.mkDerivation (finalAttrs: {
     jq
     yq
     lsof
+    zstd
   ]
   ++ lib.optionals enableDocumentation [
     (lib.getBin lowdown-unsandboxed)
@@ -258,7 +258,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withDtrace [ systemtap-sdt ]
   ++ lib.optionals pastaFod [ passt ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ util-linuxMinimal ]
-  ++ lib.optionals (lib.versionAtLeast version "2.94") [ zstd ]
   ++ lib.optionals (withPlugins && finalAttrs.doInstallCheck) [
     curl
   ]
@@ -282,7 +281,6 @@ stdenv.mkDerivation (finalAttrs: {
     rapidcheck
     toml11
   ]
-  ++ lib.optionals (lib.versionOlder version "2.94") [ libsodium ]
   # NOTE(Raito): I'd have expected that the LLVM packaging would inject the
   # libunwind library path directly in the wrappers, but it does inject
   # -lunwind without injecting the library path...
@@ -326,27 +324,6 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs --build tests doc/manual
   '';
 
-  preConfigure =
-    # Copy libboost_context so we don't get all of Boost in our closure.
-    # https://github.com/NixOS/nixpkgs/issues/45462
-    lib.optionalString (lib.versionOlder version "2.91" && !enableStatic) ''
-      mkdir -p $out/lib
-      cp -pd ${boost}/lib/{libboost_context*,libboost_thread*,libboost_system*} $out/lib
-      rm -f $out/lib/*.a
-      ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        chmod u+w $out/lib/*.so.*
-        patchelf --set-rpath $out/lib:${lib.getLib stdenv.cc.cc}/lib $out/lib/libboost_thread.so.*
-      ''}
-      ${lib.optionalString stdenv.hostPlatform.isDarwin ''
-        for LIB in $out/lib/*.dylib; do
-          chmod u+w $LIB
-          install_name_tool -id $LIB $LIB
-          install_name_tool -delete_rpath ${boost}/lib/ $LIB || true
-        done
-        install_name_tool -change ${boost}/lib/libboost_system.dylib $out/lib/libboost_system.dylib $out/lib/libboost_thread.dylib
-      ''}
-    '';
-
   # -O3 seems to anger a gcc bug and provide no performance benefit.
   # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114360
   # We use -O2 upstream https://gerrit.lix.systems/c/lix/+/554
@@ -369,10 +346,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (lib.versionAtLeast version "2.96") [
     (lib.mesonEnable "mimalloc" useMimalloc)
   ]
-  ++ lib.optionals (lib.versionAtLeast version "2.95") [
-    (lib.mesonBool "enable-contrib-plugins" withPlugins)
-  ]
   ++ [
+    (lib.mesonBool "enable-contrib-plugins" withPlugins)
     (lib.mesonEnable "seccomp-sandboxing" withLibseccomp)
     (lib.mesonEnable "dtrace-probes" withDtrace)
 
@@ -383,43 +358,26 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
   ]
-  ++
-    lib.optionals
-      (
-        stdenv.hostPlatform.isLinux
-        && finalAttrs.doInstallCheck
-        && lib.versionAtLeast version "2.94"
-        && lib.versionOlder version "2.95"
-      )
-      [
-        (lib.mesonOption "build-test-shell" "${pkgsStatic.busybox}/bin")
-      ]
-  ++
-    lib.optionals
-      (stdenv.hostPlatform.isLinux && finalAttrs.doInstallCheck && lib.versionAtLeast version "2.95")
-      [
-        (lib.mesonOption "build-test-env" (
-          lib.makeBinPath [
-            pkgsStatic.busybox
-            pkgsStatic.acl
-          ]
-        ))
-        (lib.mesonOption "build-test-shell" "${pkgsStatic.bash}/bin")
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && finalAttrs.doInstallCheck) [
+    (lib.mesonOption "build-test-env" (
+      lib.makeBinPath [
+        pkgsStatic.busybox
+        pkgsStatic.acl
       ]
-  ++
-    lib.optionals
-      (stdenv.hostPlatform.isDarwin && finalAttrs.doInstallCheck && lib.versionAtLeast version "2.95")
-      [
-        (lib.mesonOption "build-test-env" (
-          lib.makeBinPath [
-            darwin.file_cmds
-            darwin.shell_cmds
-            darwin.text_cmds
-          ]
-        ))
-        (lib.mesonOption "build-test-shell" "${bash}/bin")
+    ))
+    (lib.mesonOption "build-test-shell" "${pkgsStatic.bash}/bin")
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && finalAttrs.doInstallCheck) [
+    (lib.mesonOption "build-test-env" (
+      lib.makeBinPath [
+        darwin.file_cmds
+        darwin.shell_cmds
+        darwin.text_cmds
       ]
-  ++ lib.optionals (lib.versionAtLeast version "2.95") [
+    ))
+    (lib.mesonOption "build-test-shell" "${bash}/bin")
+  ]
+  ++ [
     "--${
       if stdenv.hostPlatform != stdenv.buildPlatform then "cross" else "native"
     }-file=${mesonCrossFile finalAttrs.builtinDeps}"
@@ -438,22 +396,10 @@ stdenv.mkDerivation (finalAttrs: {
       mkdir -p $devdoc/nix-support
       echo "devdoc internal-api $devdoc/share/doc/nix/internal-api" >> $devdoc/nix-support/hydra-build-products
     ''
-    + lib.optionalString (lib.versionOlder version "2.94") ''
-      # We do not need static archives.
-      rm $out/lib/liblix_doc.a
-    ''
     + lib.optionalString stdenv.hostPlatform.isStatic ''
       mkdir -p $out/nix-support
       echo "file binary-dist $out/bin/nix" >> $out/nix-support/hydra-build-products
     ''
-    + lib.optionalString (lib.versionOlder version "2.91" && stdenv.hostPlatform.isDarwin) ''
-      for lib in liblixutil.dylib liblixexpr.dylib; do
-        install_name_tool \
-          -change "${lib.getLib boost}/lib/libboost_context.dylib" \
-          "$out/lib/libboost_context.dylib" \
-          "$out/lib/$lib"
-      done
-    ''
     + ''
       # Drop all references to libstd++ include files due to `__FILE__` leaking in libstd++ assertions.
       find "$out" -type f -exec remove-references-to -t ${stdenv.cc.cc.stdenv.cc.cc} '{}' +
