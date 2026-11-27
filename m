From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: Improve meta.position accuracy
Date: Fri, 27 Nov 2026 11:48:00 +0000
Message-ID: <594068.patch.7d6401061387@nixpkgs.nixlore.dev>
In-Reply-To: <594068@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068/commits/7d6401061387ee9b5fa5323c3d29a319639b4bd0
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter/kernel.nix  |  4 +-
 .../vim/plugins/nvim-treesitter/overrides.nix |  6 ++-
 .../vim/plugins/utils/build-vim-plugin.nix    |  2 +
 .../vscode/extensions/vscode-utils.nix        |  3 +-
 .../networking/cluster/linkerd/generic.nix    | 10 ++++-
 .../bintools-wrapper/default.nix              |  4 +-
 pkgs/build-support/cc-wrapper/default.nix     |  3 ++
 .../dotnet/make-nuget-source/default.nix      |  6 ++-
 pkgs/by-name/az/azure-cli/package.nix         |  1 +
 pkgs/by-name/qu/quake3arena/wrapper.nix       |  4 +-
 .../tr/tree-sitter/grammars/build-grammar.nix |  3 +-
 .../tr/tree-sitter/grammars/default.nix       |  2 +
 pkgs/data/misc/nixos-artwork/wallpapers.nix   |  4 +-
 .../haskell-modules/generic-builder.nix       |  4 +-
 pkgs/development/libraries/qt-5/qtModule.nix  |  1 +
 pkgs/development/libraries/qt-6/qtModule.nix  | 15 ++-----
 .../development/tools/misc/distcc/default.nix | 44 +++++++++++--------
 .../web-apps/wordpress/packages/default.nix   |  4 ++
 .../tex/texlive/build-texlive-package.nix     |  8 +++-
 pkgs/top-level/all-packages.nix               |  9 +++-
 pkgs/top-level/php-packages.nix               |  1 +
 21 files changed, 94 insertions(+), 44 deletions(-)

diff --git a/pkgs/applications/editors/jupyter/kernel.nix b/pkgs/applications/editors/jupyter/kernel.nix
index eb73e89aef5f..a6f6b1bfef67 100644
--- a/pkgs/applications/editors/jupyter/kernel.nix
+++ b/pkgs/applications/editors/jupyter/kernel.nix
@@ -35,6 +35,7 @@ in
   create =
     {
       definitions ? default,
+      meta ? { },
     }:
     stdenv.mkDerivation {
 
@@ -94,6 +95,7 @@ in
         description = "Wrapper to create jupyter notebook kernel definitions";
         homepage = "https://jupyter.org/";
         maintainers = [ ];
-      };
+      }
+      // meta;
     };
 }
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 9eb050654f91..0fe8ca6d4bc1 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -22,7 +22,10 @@ let
     {
       language,
       requires ? [ ],
-    }:
+    }@args:
+    let
+      pos = builtins.unsafeGetAttrPos "language" args;
+    in
     vimUtils.toVimPlugin (
       # Just mkdir + ln -s; cheaper to build than to substitute (and not
       # on cache.nixos.org anyway since release.nix doesn't recurse into
@@ -30,6 +33,7 @@ let
       # round-tripping each to a remote builder is very slow.
       runCommandLocal "nvim-treesitter-queries-${language}"
         {
+          inherit pos;
           passthru = {
             inherit language requires;
             isTreesitterQuery = true;
diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
index 945ef9cb8493..c16987e733e9 100644
--- a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
@@ -23,9 +23,11 @@
       ...
     }@attrs:
     let
+      pos = attrs.pos or builtins.unsafeGetAttrPos "src" attrs;
       drv = stdenv.mkDerivation (
         attrs
         // {
+          inherit pos;
           __structuredAttrs = true;
           inherit
             unpackPhase
diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
index 67cc36a9e06b..d2075dae4d57 100644
--- a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
+++ b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
@@ -107,10 +107,11 @@ let
         vsix ? null,
         mktplcRef,
         ...
-      }:
+      }@attrs:
       assert "" == name;
       assert null == src;
       {
+        pos = builtins.unsafeGetAttrPos "mktplcRef" attrs;
         inherit (mktplcRef) version;
         pname = "${mktplcRef.publisher}-${mktplcRef.name}";
         src = if (vsix != null) then vsix else fetchVsixFromVscodeMarketplace mktplcRef;
diff --git a/pkgs/applications/networking/cluster/linkerd/generic.nix b/pkgs/applications/networking/cluster/linkerd/generic.nix
index 7df69dabc1e2..575db761ed4b 100644
--- a/pkgs/applications/networking/cluster/linkerd/generic.nix
+++ b/pkgs/applications/networking/cluster/linkerd/generic.nix
@@ -11,11 +11,16 @@
   version,
   sha256,
   vendorHash,
-}:
+  meta ? { },
+}@args:
 
+let
+  _meta = meta;
+in
 buildGoModule rec {
   pname = "linkerd-${channel}";
   inherit version vendorHash;
+  pos = builtins.unsafeGetAttrPos "channel" args;
 
   src = fetchFromGitHub {
     owner = "linkerd";
@@ -70,5 +75,6 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = [
     ];
-  };
+  }
+  // _meta;
 }
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 69dc6afc9f93..aeb06eaa5c79 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -41,6 +41,7 @@
   expand-response-params,
   targetPackages ? { },
   wrapGas ? false,
+  meta ? { },
 
   # Note: the hardening flags are part of the bintools-wrapper, rather than
   # the cc-wrapper, because a few of them are handled by the linker.
@@ -489,5 +490,6 @@ stdenvNoCC.mkDerivation {
       description =
         attrByPath [ "meta" "description" ] "System binary utilities" bintools_ + " (wrapper script)";
       priority = 10;
-    };
+    }
+    // meta;
 }
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 7e1d3fe5edcc..63196c174b62 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -76,6 +76,8 @@
   gccForLibs ? if useCcForLibs then cc else null,
   fortify-headers ? null,
   includeFortifyHeaders ? null,
+
+  meta ? { },
 }:
 
 assert nativeTools -> !propagateDoc && nativePrefix != "";
@@ -1065,6 +1067,7 @@ stdenvNoCC.mkDerivation {
       cc_ = optionalAttrs (cc != null) cc;
     in
     (optionalAttrs (cc_ ? meta) (removeAttrs cc.meta [ "priority" ]))
+    // meta
     // {
       description = attrByPath [ "meta" "description" ] "System C compiler" cc_ + " (wrapper script)";
       priority = 10;
diff --git a/pkgs/build-support/dotnet/make-nuget-source/default.nix b/pkgs/build-support/dotnet/make-nuget-source/default.nix
index 81c828e206e7..33f5757621a8 100644
--- a/pkgs/build-support/dotnet/make-nuget-source/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-source/default.nix
@@ -8,6 +8,7 @@
   name,
   description ? "",
   deps ? [ ],
+  meta ? { },
   ...
 }@args:
 
@@ -31,7 +32,10 @@ stdenvNoCC.mkDerivation (
         python -P ${./extract-licenses-from-nupkgs.py} $out/lib > $out/share/licenses
       '';
 
-      meta.description = description;
+      meta = {
+        inherit description;
+      }
+      // meta;
     }
     (
       removeAttrs args [
diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index f0b6c89b32b0..2acb61fca5a7 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -55,6 +55,7 @@ let
         {
           format = "wheel";
           src = fetchurl { inherit url hash; };
+          pos = builtins.unsafeGetAttrPos "description" args;
           passthru = {
             updateScript = extensionUpdateScript { inherit pname; };
             tests.azWithExtension = testAzWithExts [ self ];
diff --git a/pkgs/by-name/qu/quake3arena/wrapper.nix b/pkgs/by-name/qu/quake3arena/wrapper.nix
index 0a69a3ce39dc..acc162845787 100644
--- a/pkgs/by-name/qu/quake3arena/wrapper.nix
+++ b/pkgs/by-name/qu/quake3arena/wrapper.nix
@@ -12,6 +12,7 @@
   pname ? (lib.head paks).pname,
   version ? (lib.head paks).version,
   description ? "",
+  meta ? { },
 }:
 
 let
@@ -73,5 +74,6 @@ stdenv.mkDerivation {
       license
       ;
     inherit (ioquake3.meta) platforms;
-  };
+  }
+  // meta;
 }
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
index 177c031e1d62..b16733cf7d15 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/build-grammar.nix
@@ -11,6 +11,7 @@
   version,
   src,
   meta ? { },
+  pos ? builtins.unsafeGetAttrPos "language" args,
   generate ? false,
   excludeBrokenTreeSitterJson ? false,
   ...
@@ -25,7 +26,7 @@ stdenv.mkDerivation (
   {
     pname = "tree-sitter-${language}";
 
-    inherit version src;
+    inherit version src pos;
 
     __structuredAttrs = true;
 
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/default.nix b/pkgs/by-name/tr/tree-sitter/grammars/default.nix
index a9a3dffcc78f..fee3c1128bb4 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/default.nix
+++ b/pkgs/by-name/tr/tree-sitter/grammars/default.nix
@@ -57,6 +57,8 @@ lib.mapAttrs' (
       # Default to the source attr name as the language
       inherit language;
 
+      pos = builtins.unsafeGetAttrPos language grammar-sources;
+
       # Insert auto-update support
       passthru.updateScript = nix-update-script {
         extraArgs = [
diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index c9c1c480a87f..ef36ed56f9c4 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -13,6 +13,7 @@ let
       description,
       dimensions,
       license ? lib.licenses.free,
+      meta ? { },
     }:
 
     let
@@ -85,7 +86,8 @@ let
           inherit description license;
           homepage = "https://github.com/NixOS/nixos-artwork";
           platforms = lib.platforms.all;
-        };
+        }
+        // meta;
       };
     in
     pkg;
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 8e9cbc533f30..f7afb4642636 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -637,6 +637,8 @@ let
       + lib.optionalString (env ? NIX_CFLAGS_COMPILE) (" " + env.NIX_CFLAGS_COMPILE);
   };
 
+  pos = builtins.unsafeGetAttrPos "pname" args;
+
 in
 lib.fix (
   drv:
@@ -655,7 +657,7 @@ lib.fix (
 
       setOutputFlags = false;
 
-      pos = builtins.unsafeGetAttrPos "pname" args;
+      inherit pos;
 
       prePhases = [ "setupCompilerEnvironmentPhase" ];
       preConfigurePhases = [ "compileBuildDriverPhase" ];
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index db3519cdda51..37fa0c25e3fe 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -26,6 +26,7 @@ mkDerivation (
   args
   // {
     inherit pname version src;
+    pos = args.pos or builtins.unsafeGetAttrPos "pname" args;
     patches = (args.patches or [ ]) ++ (patches.${pname} or [ ]);
 
     buildInputs = args.buildInputs or [ ];
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index ccc847be188f..d36ff8efb218 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation (
   args
   // {
     inherit pname version src;
+    pos = args.pos or builtins.unsafeGetAttrPos "pname" args;
     patches = args.patches or patches.${pname} or [ ];
 
     buildInputs =
@@ -65,15 +66,7 @@ stdenv.mkDerivation (
     dontWrapQtApps = args.dontWrapQtApps or true;
 
     __structuredAttrs = true;
-  }
-)
-// {
-  meta =
-
-    let
-      pos = builtins.unsafeGetAttrPos "pname" args;
-    in
-    {
+    meta = {
       homepage = "https://www.qt.io/";
       description = "Cross-platform application framework for C++";
       license = with lib.licenses; [
@@ -86,7 +79,7 @@ stdenv.mkDerivation (
         nickcao
       ];
       platforms = lib.platforms.unix;
-      position = "${pos.file}:${toString pos.line}";
     }
     // (args.meta or { });
-}
+  }
+)
diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
index 54c88d3e4976..f01c407e1a53 100644
--- a/pkgs/development/tools/misc/distcc/default.nix
+++ b/pkgs/development/tools/misc/distcc/default.nix
@@ -78,25 +78,31 @@ let
       # variables like DISTCC_HOSTS, DISTCC_DIR, ...
       links =
         extraConfig:
-        (runCommand "distcc-links" { passthru.gcc = gcc.cc; } ''
-          mkdir -p $out/bin
-          if [ -x "${gcc.cc}/bin/gcc" ]; then
-            cat > $out/bin/gcc << EOF
-            #!${runtimeShell}
-            ${extraConfig}
-            exec ${distcc}/bin/distcc gcc "\$@"
-          EOF
-            chmod +x $out/bin/gcc
-          fi
-          if [ -x "${gcc.cc}/bin/g++" ]; then
-            cat > $out/bin/g++ << EOF
-            #!${runtimeShell}
-            ${extraConfig}
-            exec ${distcc}/bin/distcc g++ "\$@"
-          EOF
-            chmod +x $out/bin/g++
-          fi
-        '');
+        (runCommand "distcc-links"
+          {
+            passthru.gcc = gcc.cc;
+            meta = distcc.meta;
+          }
+          ''
+            mkdir -p $out/bin
+            if [ -x "${gcc.cc}/bin/gcc" ]; then
+              cat > $out/bin/gcc << EOF
+              #!${runtimeShell}
+              ${extraConfig}
+              exec ${distcc}/bin/distcc gcc "\$@"
+            EOF
+              chmod +x $out/bin/gcc
+            fi
+            if [ -x "${gcc.cc}/bin/g++" ]; then
+              cat > $out/bin/g++ << EOF
+              #!${runtimeShell}
+              ${extraConfig}
+              exec ${distcc}/bin/distcc g++ "\$@"
+            EOF
+              chmod +x $out/bin/g++
+            fi
+          ''
+        );
 
       tests.nixos = nixosTests.distccd;
       updateScript = gitUpdater {
diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index 3e459ea77280..6dfea905becc 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -70,6 +70,7 @@ let
             meta = {
               license = lib.licenses.${license};
             }
+            // (args.meta or { })
             // (args.passthru or { });
           }
           // lib.optionalAttrs (type == "language") {
@@ -95,6 +96,7 @@ let
             "pname"
             "version"
             "passthru"
+            "meta"
           ]
         )
       ) { };
@@ -108,12 +110,14 @@ let
           pname,
           data,
           license,
+          meta ? { },
         }:
         mkWordpressDerivation {
           inherit type pname license;
           version = data.version;
 
           src = fetchWordpress type data;
+          inherit meta;
         }
       ) { };
 
diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
index 8c438dc5b40b..fef737c36cdc 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
@@ -57,9 +57,13 @@
   hasJar ? false,
   catalogue ? pname,
   extraNativeBuildInputs ? [ ],
+  meta ? { },
   ...
 }@args:
 
+let
+  _meta = meta;
+in
 let
   # common metadata
   name = "${pname}-${version}${extraVersion}";
@@ -90,7 +94,8 @@ let
   }
   // lib.optionalAttrs hasJar {
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
-  };
+  }
+  // _meta;
 
   # if binfiles contains exactly one entry, use it as mainProgram, but allow overrides via args.mainProgram
   mainProgram =
@@ -281,6 +286,7 @@ let
     runCommand name
       {
         __structuredAttrs = true;
+        pos = builtins.unsafeGetAttrPos "shortdesc" args;
         inherit meta outputDrvs;
         outputs = if outputs != [ ] then outputs else [ "out" ];
         passthru = removeAttrs passthru [ "outputSpecified" ] // {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1794d8a4803..539ced713409 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4488,12 +4488,17 @@ with pkgs;
     makeOverridable
       (
         { extraConfig, cc }:
-        cc.override {
+        (cc.override {
           cc = ccache.links {
             inherit extraConfig;
             unwrappedCC = cc.cc;
           };
-        }
+        }).overrideAttrs
+          (old: {
+            meta = (old.meta or { }) // {
+              inherit (ccache.meta) position;
+            };
+          })
       )
       {
         extraConfig = "";
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 24a07f88d3ce..718d7641644f 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -116,6 +116,7 @@ lib.makeScope pkgs.newScope (
       stdenv.mkDerivation (
         (removeAttrs args [ "name" ])
         // {
+          pos = args.pos or builtins.unsafeGetAttrPos "name" args;
           pname = "php-${name}";
           extensionName = extName;
 
