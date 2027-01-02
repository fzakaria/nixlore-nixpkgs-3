From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bat-extras.buildBatExtrasPkg: use lib.extendMkDerivation
Date: Sat, 02 Jan 2027 14:15:40 +0000
Message-ID: <610637.patch.2c8511fdf597@nixpkgs.nixlore.dev>
In-Reply-To: <610637@nixpkgs.nixlore.dev>
References: <610637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610637/commits/2c8511fdf597b42777d602469ab54f399b018e87
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/bat-extras/buildBatExtrasPkg.nix     | 182 +++++++++---------
 1 file changed, 91 insertions(+), 91 deletions(-)

diff --git a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
index 9779438c460f..fd2bbbca5f9a 100644
--- a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
+++ b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
@@ -11,107 +11,107 @@
   nushell,
   zsh,
 }:
-let
-  cleanArgs = lib.flip removeAttrs [
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+  excludeDrvArgNames = [
     "name"
     "dependencies"
-    "meta"
     "shellInit"
   ];
-in
-{
-  name,
-  dependencies,
-  meta ? { },
-  # Config for the `shellInit` passthru (a `shell -> string`
-  # function returning the shell-specific init snippet for the bat-extras
-  # package). Specified as an attrset with a 'flags' string list argument.
-  # If null, there is no shell init for the package.
-  shellInit ? null,
-  ...
-}@args:
-stdenv.mkDerivation (
-  finalAttrs:
-  cleanArgs args
-  // {
-    pname = name;
-    inherit (core) version;
+  extendDrvArgs =
+    finalAttrs:
+    args@{
+      name,
+      dependencies,
+      # Config for the `shellInit` passthru (a `shell -> string`
+      # function returning the shell-specific init snippet for the bat-extras
+      # package). Specified as an attrset with a 'flags' string list argument.
+      # If null, there is no shell init for the package.
+      shellInit ? null,
+      ...
+    }:
+    {
+      pname = name;
+      inherit (core) version;
 
-    src = core;
+      src = core;
 
-    nativeBuildInputs = [ makeWrapper ];
-    # Make the dependencies available to the tests.
-    buildInputs = dependencies;
+      nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [ makeWrapper ];
+      # Make the dependencies available to the tests.
+      buildInputs = args.buildInputs or [ ] ++ dependencies;
 
-    # Patch shebangs now because our tests rely on them
-    postPatch = (args.postPatch or "") + ''
-      patchShebangs --host bin/${name}
-    '';
+      # Patch shebangs now because our tests rely on them
+      postPatch = args.postPatch or "" + ''
+        patchShebangs --host bin/${name}
+      '';
 
-    dontConfigure = true;
-    dontBuild = true; # we've already built it
+      dontConfigure = args.dontConfigure or true;
+      dontBuild = args.dontBuild or true; # we've already built it
 
-    doCheck = args.doCheck or true;
-    nativeCheckInputs = [
-      bat
-      bash
-      fish
-      nushell
-      zsh
-    ]
-    ++ (lib.optionals stdenv.hostPlatform.isDarwin [ getconf ]);
-    checkPhase = ''
-      runHook preCheck
-      bash ./test.sh --compiled --suite ${name} --verbose --snapshot:show
-      runHook postCheck
-    '';
+      doCheck = args.doCheck or true;
+      nativeCheckInputs =
+        args.nativeCheckInputs or [ ]
+        ++ [
+          bat
+          bash
+          fish
+          nushell
+          zsh
+        ]
+        ++ (lib.optionals stdenv.hostPlatform.isDarwin [ getconf ]);
+      checkPhase = ''
+        runHook preCheck
+        bash ./test.sh --compiled --suite ${name} --verbose --snapshot:show
+        runHook postCheck
+      '';
 
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/bin
-      cp -p bin/${name} $out/bin/${name}
-    ''
-    + lib.optionalString (dependencies != [ ]) ''
-      wrapProgram $out/bin/${name} \
-        --prefix PATH : ${lib.makeBinPath dependencies}
-    ''
-    + ''
-      runHook postInstall
-    '';
+      installPhase = ''
+        runHook preInstall
+        mkdir -p $out/bin
+        cp -p bin/${name} $out/bin/${name}
+      ''
+      + lib.optionalString (dependencies != [ ]) ''
+        wrapProgram $out/bin/${name} \
+          --prefix PATH : ${lib.makeBinPath dependencies}
+      ''
+      + ''
+        runHook postInstall
+      '';
 
-    # We have already patched
-    dontPatchShebangs = true;
+      # We have already patched
+      dontPatchShebangs = args.dontPatchShebangs or true;
 
-    passthru =
-      let
-        initScript =
-          {
-            program,
-            shell,
-            flags ? [ ],
-          }:
-          if (shell != "fish") then
-            ''
-              eval "$(${lib.getExe program} ${toString flags})"
-            ''
-          else
-            ''
-              ${lib.getExe program} ${toString flags} | source
-            '';
-      in
-      {
-        shellInit =
-          shell:
-          if shellInit == null then
-            ""
-          else
-            initScript {
-              program = finalAttrs.finalPackage;
-              inherit shell;
-              flags = shellInit.flags or [ ];
-            };
-      };
+      passthru =
+        let
+          initScript =
+            {
+              program,
+              shell,
+              flags ? [ ],
+            }:
+            if shell == "fish" then
+              ''
+                ${lib.getExe program} ${toString flags} | source
+              ''
+            else
+              ''
+                eval "$(${lib.getExe program} ${toString flags})"
+              '';
+        in
+        {
+          shellInit =
+            shell:
+            if shellInit == null then
+              ""
+            else
+              initScript {
+                program = finalAttrs.finalPackage;
+                inherit shell;
+                flags = shellInit.flags or [ ];
+              };
+        }
+        // args.passthru or { };
 
-    meta = core.meta // { mainProgram = name; } // meta;
-  }
-)
+      meta = core.meta // { mainProgram = name; } // args.meta or { };
+    };
+}
