From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve.mkDerivation: export the correct overrideAttrs
Date: Sun, 20 Dec 2026 21:15:58 +0000
Message-ID: <604762.c7894703487@nixpkgs.nixlore.dev>
In-Reply-To: <604762@nixpkgs.nixlore.dev>
References: <604762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604762#issuecomment-7894703487
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Folding this in as an attr isn't quite what I had in mind (not that that's a non-starter) and I haven't had time to actually try to think this approach through yet, but I drafted a test for resholve to carry yesterday so I did try adapting it to this approach:
```
diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
index a2cc8aaffe69..e002451aebc7 100644
--- a/pkgs/development/misc/resholve/test.nix
+++ b/pkgs/development/misc/resholve/test.nix
@@ -189,6 +189,63 @@ rec {
     '';
   };
 
+  overrideInnerAndOuter = let
+    broken = resholve.mkDerivation (finalAttrs: {
+      pname = "broken";
+      version = "unreleased";
+
+      src = rSrc;
+      setSourceRoot = "sourceRoot=$(echo */tests/nix/future_perfect_tense)";
+
+      # I'm just broken
+      installPhase = ''
+        exit 1
+      '';
+
+      # me too
+      postResholve = ''
+        exit 2
+      '';
+
+      solutions = {
+        conjure = {
+          scripts = [ "bin/conjure.sh" ];
+          interpreter = "${bash}/bin/bash";
+          inputs = [ module1 ];
+          fake = {
+            external = [
+              "jq"
+              "openssl"
+            ];
+          };
+        };
+      };
+      # I work
+      outerDrvOverlay = oldResholved: {
+        postFixup = ''
+          echo resholved postFixup fixed
+        '';
+      };
+
+    });
+    in
+    (broken.overrideAttrs
+    (oldUnresholved: {
+      # I work, too
+      installPhase = ''
+        mkdir -p $out/bin
+        install conjure.sh $out/bin/conjure.sh
+        echo unresholved installPhase fixed
+      '';
+      # I don't work
+      outerDrvOverlay = oldResholved: {
+        postFixup = ''
+          echo resholved postFixup fixed
+        '';
+      };
+    }));
```
Trying to actually set the outerDrvOverlay works from the initial expression, but trying to do that via an override does produce the string coercion error:
```
$ nix-build -A resholve.tests.overrideInnerAndOuter --show-trace
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'broken-unreleased'
         whose name attribute is located at /Users/abathur/work/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'preFixup' of derivation 'broken-unreleased'
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:288:9:
          287|         # LOGLEVEL="INFO";
          288|         preFixup = phraseSolutions unresholved.solutions unresholved;
             |         ^
          289|

       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:288:20:
          287|         # LOGLEVEL="INFO";
          288|         preFixup = phraseSolutions unresholved.solutions unresholved;
             |                    ^
          289|

       … while calling 'phraseSolutions'
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:185:16:
          184|   phraseSolutions =
          185|     solutions: unresholved: phraseContextForOut (phraseCommands solutions unresholved);
             |                ^
          186|

       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:185:29:
          184|   phraseSolutions =
          185|     solutions: unresholved: phraseContextForOut (phraseCommands solutions unresholved);
             |                             ^
          186|

       … while calling 'phraseContextForOut'
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:181:25:
          180|     };
          181|   phraseContextForOut = invokable: phraseContext { inherit invokable; };
             |                         ^
          182|

       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:181:36:
          180|     };
          181|   phraseContextForOut = invokable: phraseContext { inherit invokable; };
             |                                    ^
          182|

       … while calling 'phraseContext'
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:162:5:
          161|   phraseContext =
          162|     {
             |     ^
          163|       invokable,

       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:185:50:
          184|   phraseSolutions =
          185|     solutions: unresholved: phraseContextForOut (phraseCommands solutions unresholved);
             |                                                  ^
          186|

       … while calling 'phraseCommands'
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:151:16:
          150|   phraseCommands =
          151|     solutions: unresholved:
             |                ^
          152|     builtins.concatStringsSep "\n" (

       … while calling the 'concatStringsSep' builtin
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:152:5:
          151|     solutions: unresholved:
          152|     builtins.concatStringsSep "\n" (
             |     ^
          153|       lib.mapAttrsToList phraseInvocation (injectUnresholved solutions unresholved)

       … while calling 'phraseInvocation'
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/resholve-utils.nix:138:15:
          137|   phraseInvocation =
          138|     solution: value:
             |               ^
          139|     if validateSolution value then

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'more-binlore'
         whose name attribute is located at /Users/abathur/work/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'more-binlore'
         at /Users/abathur/work/nixpkgs/pkgs/build-support/trivial-builders/default.nix:88:9:
           87|         inherit name;
           88|         buildCommand = lib.toFunction buildCommand finalAttrs;
             |         ^
           89|         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);

       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/build-support/trivial-builders/default.nix:88:24:
           87|         inherit name;
           88|         buildCommand = lib.toFunction buildCommand finalAttrs;
             |                        ^
           89|         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);

       … while calling 'toFunction'
         at /Users/abathur/work/nixpkgs/lib/trivial.nix:1236:16:
         1235|   */
         1236|   toFunction = v: if isFunction v then v else k: v;
             |                ^
         1237|

       … while evaluating a branch condition
         at /Users/abathur/work/nixpkgs/lib/trivial.nix:1236:19:
         1235|   */
         1236|   toFunction = v: if isFunction v then v else k: v;
             |                   ^
         1237|

       … from call site
         at /Users/abathur/work/nixpkgs/lib/trivial.nix:1236:22:
         1235|   */
         1236|   toFunction = v: if isFunction v then v else k: v;
             |                      ^
         1237|

       … while calling anonymous lambda
         at /Users/abathur/work/nixpkgs/lib/trivial.nix:1144:5:
         1143|     in
         1144|     f:
             |     ^
         1145|     # Equivalent to `isLambda f || (f ? __functor && isFunction f.__functor && isFunction (f.__functor f))`

       … in the left operand of the OR (||) operator
         at /Users/abathur/work/nixpkgs/lib/trivial.nix:1148:5:
         1147|     isLambda f
         1148|     || (
             |     ^
         1149|       f ? __functor

       … while calling the 'isFunction' builtin
         at /Users/abathur/work/nixpkgs/lib/trivial.nix:1147:5:
         1146|     # but faster when `f.__functor` and `f.__functor f` are both lambdas.
         1147|     isLambda f
             |     ^
         1148|     || (

       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/development/tools/analysis/binlore/default.nix:101:11:
          100|         cat ${
          101|           lib.concatMapStrings (x: x + "/$lorefile ") (
             |           ^
          102|             map (make lore) (map lib.getBin (builtins.filter lib.isDerivation drvs))

       … while calling 'concatMapStrings'
         at /Users/abathur/work/nixpkgs/lib/strings.nix:146:25:
          145|   */
          146|   concatMapStrings = f: list: concatStrings (map f list);
             |                         ^
          147|

       … while calling the 'concatStringsSep' builtin
         at /Users/abathur/work/nixpkgs/lib/strings.nix:146:31:
          145|   */
          146|   concatMapStrings = f: list: concatStrings (map f list);
             |                               ^
          147|

       … while calling anonymous lambda
         at /Users/abathur/work/nixpkgs/pkgs/development/tools/analysis/binlore/default.nix:101:33:
          100|         cat ${
          101|           lib.concatMapStrings (x: x + "/$lorefile ") (
             |                                 ^
          102|             map (make lore) (map lib.getBin (builtins.filter lib.isDerivation drvs))

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'broken-unresholved-unreleased-binlore'
         whose name attribute is located at /Users/abathur/work/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'broken-unresholved-unreleased-binlore'
         at /Users/abathur/work/nixpkgs/pkgs/build-support/trivial-builders/default.nix:88:9:
           87|         inherit name;
           88|         buildCommand = lib.toFunction buildCommand finalAttrs;
             |         ^
           89|         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);

       (7 duplicate frames omitted)

       … from call site
         at /Users/abathur/work/nixpkgs/pkgs/development/tools/analysis/binlore/default.nix:134:13:
          133|
          134|           ${lore.callback lore drv}
             |             ^
          135|         ''

       … while calling 'callback'
         at /Users/abathur/work/nixpkgs/pkgs/development/tools/analysis/binlore/default.nix:63:22:
           62|     #   uses of binlore.
           63|     callback = lore: drv: ''
             |                      ^
           64|       if [[ -d "${drv}/bin" ]] || [[ -d "${drv}/lib" ]] || [[ -d "${drv}/libexec" ]]; then

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'broken-unresholved-unreleased'
         whose name attribute is located at /Users/abathur/work/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'outerDrvOverlay' of derivation 'broken-unresholved-unreleased'
         at /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/test.nix:241:7:
          240|       # I don't work
          241|       outerDrvOverlay = oldResholved: {
             |       ^
          242|         # hopefully I work

       error: cannot coerce a function to a string: «lambda outerDrvOverlay @ /Users/abathur/work/nixpkgs/pkgs/development/misc/resholve/test.nix:241:25»
```
