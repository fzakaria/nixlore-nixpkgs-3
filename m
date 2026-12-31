From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mold: add Darwin support
Date: Thu, 31 Dec 2026 13:01:33 +0000
Message-ID: <609808.patch.5cc765a544cd@nixpkgs.nixlore.dev>
In-Reply-To: <609808@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808/commits/5cc765a544cd0ba433cdf3209a04684a96a3c3d3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mold 3.1.0 can link Mach-O files when run as `ld64.mold`.

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 31 +++++----
 pkgs/stdenv/adapters.nix                   | 75 ++++++++++++----------
 pkgs/top-level/all-packages.nix            | 18 ++++--
 3 files changed, 74 insertions(+), 50 deletions(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 861e3023394a..258722e672e7 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -47,6 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     ln -s $out/bin/{,ld.}mold
+    ln -s $out/bin/{,ld64.}mold
 
     installManPage docs/mold.1
     ln -s $out/share/man/man1/{,ld.}mold.1.gz
@@ -57,24 +58,32 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux (
+    tests =
       let
+        inherit (stdenv.hostPlatform) isDarwin isLinux;
         emulator = stdenv.hostPlatform.emulator buildPackages;
         helloTest =
           name: helloMold:
           let
-            command = "$READELF -p .comment ${lib.getExe helloMold}";
+            exe = lib.getExe helloMold;
+            # mold records its name in .comment (ELF) or its tool ID in LC_BUILD_VERSION (Mach-O).
+            command =
+              if isDarwin then
+                "$OBJDUMP --macho --non-verbose --private-headers ${exe}"
+              else
+                "$READELF -p .comment ${exe}";
+            marker = if isDarwin then "tool 54321" else "mold";
           in
           runCommandCC "mold-${name}-test" { passthru = { inherit helloMold; }; } ''
             echo "Testing running the 'hello' binary which should be linked with 'mold'" >&2
-            ${emulator} ${lib.getExe helloMold}
+            ${emulator} ${exe}
 
-            echo "Checking for mold in the '.comment' section" >&2
+            echo "Checking for '${marker}' in the output of '${command}'" >&2
             if output=$(${command} 2>&1); then
-              if grep -Fw -- "mold" - <<< "$output"; then
+              if grep -Fw -- "${marker}" - <<< "$output"; then
                 touch $out
               else
-                echo "No mention of 'mold' detected in the '.comment' section" >&2
+                echo "No mention of '${marker}' detected" >&2
                 echo "The command was:" >&2
                 echo "${command}" >&2
                 echo "The output was:" >&2
@@ -106,14 +115,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
             env.NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
           })
         );
+      }
+      # `mold -run` is not supported on Darwin.
+      // lib.optionalAttrs isLinux {
         run = runCommand "mold-run-test" { } ''
           ${emulator} ${lib.getExe mold-unwrapped} -run true
-          if [[ "$?" == 0 ]]; then
-            touch $out
-          fi
+          touch $out
         '';
-      }
-    );
+      };
   };
 
   meta = {
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index a6cef3632917..b96cd1b12a46 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -320,43 +320,48 @@ rec {
 
   useMoldLinker =
     stdenv:
-    if stdenv.targetPlatform.isDarwin then
-      throw "Mold can't be used to emit Mach-O (Darwin) binaries"
-    else
-      let
-        bintools = stdenv.cc.bintools.override {
-          extraBuildCommands = ''
-            pushd $out/bin
-            ln -s ${pkgs.buildPackages.mold}/bin/${stdenv.cc.bintools.targetPrefix}ld.mold ${stdenv.cc.bintools.targetPrefix}ld.mold
+    let
+      inherit (stdenv.cc.bintools) targetPrefix;
+      # When targeting Darwin, clang looks for `ld64.mold` and GCC for `ld.mold`.
+      linkers = [ "ld.mold" ] ++ lib.optional stdenv.targetPlatform.isDarwin "ld64.mold";
+      bintools = stdenv.cc.bintools.override {
+        extraBuildCommands = ''
+          pushd $out/bin
+        ''
+        + lib.concatMapStrings (
+          linker:
+          ''
+            ln -s ${pkgs.buildPackages.mold}/bin/${targetPrefix}${linker} ${targetPrefix}${linker}
           '' # Pre-generated configure scripts call the linker binary without the target prefix when cross compiling.
-          + lib.optionalString (stdenv.cc.bintools.targetPrefix != "") ''
-            ln -s ${stdenv.cc.bintools.targetPrefix}ld.mold ld.mold
+          + lib.optionalString (targetPrefix != "") ''
+            ln -s ${targetPrefix}${linker} ${linker}
           ''
-          + ''
-            popd
-          '';
-        };
-      in
-      stdenv.override (
-        old:
-        {
-          allowedRequisites = null;
-          cc = stdenv.cc.override { inherit bintools; };
-          # gcc >12.1.0 supports '-fuse-ld=mold'
-          # the wrap ld above in bintools supports gcc <12.1.0 and shouldn't harm >12.1.0
-          # https://github.com/rui314/mold#how-to-use
-        }
-        //
-          lib.optionalAttrs
-            (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12"))
-            {
-              mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
-                env = (args.env or { }) // {
-                  NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
-                };
-              });
-            }
-      );
+        ) linkers
+        + ''
+          popd
+        '';
+      };
+    in
+    stdenv.override (
+      old:
+      {
+        allowedRequisites = null;
+        cc = stdenv.cc.override { inherit bintools; };
+        # gcc >12.1.0 supports '-fuse-ld=mold'
+        # the wrap ld above in bintools supports gcc <12.1.0 and shouldn't harm >12.1.0
+        # https://github.com/rui314/mold#how-to-use
+      }
+      //
+        lib.optionalAttrs
+          (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12"))
+          {
+            mkDerivationFromStdenv = extendMkDerivationArgs old (args: {
+              env = (args.env or { }) // {
+                NIX_CFLAGS_LINK = toString (args.env.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+              };
+            });
+          }
+    );
 
   useWildLinker =
     stdenv:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19cd9c395fdc..b5aee4209ee3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4649,10 +4649,20 @@ with pkgs;
 
   mold = wrapBintoolsWith {
     bintools = mold-unwrapped;
-    extraBuildCommands = ''
-      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold-unwrapped}/bin/ld.mold
-      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold-unwrapped}/bin/mold
-    '';
+    extraBuildCommands =
+      let
+        inherit (targetPackages.stdenv.cc.bintools) targetPrefix;
+        ldWrapper = ../build-support/bintools-wrapper/ld-wrapper.sh;
+        # mold only links Mach-O when run as ld64.mold, but GCC looks for ld.mold.
+        linker = if stdenv.targetPlatform.isDarwin then "ld64.mold" else "ld.mold";
+      in
+      ''
+        wrap ${targetPrefix}ld.mold ${ldWrapper} ${mold-unwrapped}/bin/${linker}
+        wrap ${targetPrefix}mold ${ldWrapper} ${mold-unwrapped}/bin/mold
+      ''
+      + lib.optionalString stdenv.targetPlatform.isDarwin ''
+        wrap ${targetPrefix}ld64.mold ${ldWrapper} ${mold-unwrapped}/bin/ld64.mold
+      '';
   };
 
   mopsa = ocamlPackages.mopsa.bin;
