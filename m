From: "gregorywaynepower" <gregorywaynepower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: josm: Request to add GDK_SCALE as option
Date: Mon, 28 Dec 2026 18:53:17 +0000
Message-ID: <607932.c8160845998@nixpkgs.nixlore.dev>
In-Reply-To: <607932@nixpkgs.nixlore.dev>
References: <607932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607932#issuecomment-8160845998
X-GitHub-Login: gregorywaynepower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir Thank you for the suggestion! It unfortunately does not compile in the `nixos-unstable` branch.

Here's what I get from the full stack trace:
```
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-bonobo-ws-27.05.20261216.23bf328'
         whose name attribute is located at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-bonobo-ws-27.05.20261216.23bf328'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/nixos/modules/system/activation/top-level.nix:64:7:
           63|       # We handle assertions here so that merely evaluating the name attribute (e.g. in `nix flake show`) doesn't trigger heavy instantiations.
           64|       buildCommand = lib.asserts.checkAssertWarn config.assertions config.warnings systemBuilder;
             |       ^
           65|

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/nixos/modules/system/activation/top-level.nix:64:22:
           63|       # We handle assertions here so that merely evaluating the name attribute (e.g. in `nix flake show`) doesn't trigger heavy instantiations.
           64|       buildCommand = lib.asserts.checkAssertWarn config.assertions config.warnings systemBuilder;
             |                      ^
           65|

       … while calling 'checkAssertWarn'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/asserts.nix:196:27:
          195|   checkAssertWarn =
          196|     assertions: warnings: val:
             |                           ^
          197|     let

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/asserts.nix:203:7:
          202|     else
          203|       showWarnings warnings val;
             |       ^
          204|

       … while calling 'showWarnings'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1051:28:
         1050|
         1051|   showWarnings = warnings: res: foldr warn res warnings;
             |                            ^
         1052|

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1051:33:
         1050|
         1051|   showWarnings = warnings: res: foldr warn res warnings;
             |                                 ^
         1052|

       … while calling 'foldr'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/lists.nix:138:14:
          137|   foldr =
          138|     op: nul: list:
             |              ^
          139|     let

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/lists.nix:143:5:
          142|     in
          143|     fold' 0;
             |     ^
          144|

       … while calling 'fold''
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/lists.nix:141:15:
          140|       len = length list;
          141|       fold' = n: if n == len then nul else op (elemAt list n) (fold' (n + 1));
             |               ^
          142|     in

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'etc'
         whose name attribute is located at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'etc'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/trivial-builders/default.nix:88:9:
           87|         inherit name;
           88|         buildCommand = lib.toFunction buildCommand finalAttrs;
             |         ^
           89|         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/trivial-builders/default.nix:88:24:
           87|         inherit name;
           88|         buildCommand = lib.toFunction buildCommand finalAttrs;
             |                        ^
           89|         passAsFile = defaultPassAsFile ++ (userAttrs.passAsFile or [ ]);

       … while calling 'toFunction'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1236:16:
         1235|   */
         1236|   toFunction = v: if isFunction v then v else k: v;
             |                ^
         1237|

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1236:19:
         1235|   */
         1236|   toFunction = v: if isFunction v then v else k: v;
             |                   ^
         1237|

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1236:22:
         1235|   */
         1236|   toFunction = v: if isFunction v then v else k: v;
             |                      ^
         1237|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1144:5:
         1143|     in
         1144|     f:
             |     ^
         1145|     # Equivalent to `isLambda f || (f ? __functor && isFunction f.__functor && isFunction (f.__functor f))`

       … in the left operand of the OR (||) operator
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1148:5:
         1147|     isLambda f
         1148|     || (
             |     ^
         1149|       f ? __functor

       … while calling the 'isFunction' builtin
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/trivial.nix:1147:5:
         1146|     # but faster when `f.__functor` and `f.__functor f` are both lambdas.
         1147|     isLambda f
             |     ^
         1148|     || (

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/nixos/modules/system/etc/etc.nix:56:11:
           55|         mkdir -p "$out/etc"
           56|         ${lib.concatMapStringsSep "\n" (
             |           ^
           57|           etcEntry:

       … while calling 'concatMapStringsSep'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:283:13:
          282|   concatMapStringsSep =
          283|     sep: f: list:
             |             ^
          284|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:284:5:
          283|     sep: f: list:
          284|     concatStringsSep sep (map f list);
             |     ^
          285|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/nixos/modules/system/etc/etc.nix:57:11:
           56|         ${lib.concatMapStringsSep "\n" (
           57|           etcEntry:
             |           ^
           58|           lib.escapeShellArgs [

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/nixos/modules/system/etc/etc.nix:58:11:
           57|           etcEntry:
           58|           lib.escapeShellArgs [
             |           ^
           59|             "makeEtcEntry"

       … while calling 'concatMapStringsSep'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:283:13:
          282|   concatMapStringsSep =
          283|     sep: f: list:
             |             ^
          284|     concatStringsSep sep (map f list);

       … while calling the 'concatStringsSep' builtin
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:284:5:
          283|     sep: f: list:
          284|     concatStringsSep sep (map f list);
             |     ^
          285|

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:1257:5:
         1256|     in
         1257|     arg:
             |     ^
         1258|     let

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:1268:5:
         1267|     in
         1268|     if alreadyEscaped string == null then "'${escapeQuotes string}'" else string;
             |     ^
         1269|

       … while calling the 'match' builtin
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:1268:8:
         1267|     in
         1268|     if alreadyEscaped string == null then "'${escapeQuotes string}'" else string;
             |        ^
         1269|

       … while evaluating the second argument passed to builtins.match

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:1266:9:
         1265|         # dependency on the entire original source.
         1266|         if isPath arg && !isStorePath arg then "${arg}" else toString arg;
             |         ^
         1267|     in

       … in the left operand of the AND (&&) operator
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:1266:23:
         1265|         # dependency on the entire original source.
         1266|         if isPath arg && !isStorePath arg then "${arg}" else toString arg;
             |                       ^
         1267|     in

       … while calling the 'isPath' builtin
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/strings.nix:1266:12:
         1265|         # dependency on the entire original source.
         1266|         if isPath arg && !isStorePath arg then "${arg}" else toString arg;
             |            ^
         1267|     in

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'dbus-1'
         whose name attribute is located at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'serviceDirectories' of derivation 'dbus-1'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/by-name/ma/makeDBusConf/package.nix:19:13:
           18|   {
           19|     inherit serviceDirectories suidHelper apparmor;
             |             ^
           20|     preferLocalBuild = true;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'system-path'
         whose name attribute is located at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'chosenOutputs' of derivation 'system-path'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/buildenv/default.nix:113:9:
          112|
          113|         chosenOutputs = map (drv: {
             |         ^
          114|           paths =

       … while evaluating list element at index 42

       … while evaluating attribute 'paths'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/buildenv/default.nix:114:11:
          113|         chosenOutputs = map (drv: {
          114|           paths =
             |           ^
          115|             # First add the usual output(s): respect if user has chosen explicitly,

       … while evaluating a branch condition
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/buildenv/default.nix:120:15:
          119|             (
          120|               if
             |               ^
          121|                 (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null

       … in the left operand of the AND (&&) operator
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/buildenv/default.nix:121:66:
          120|               if
          121|                 (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
             |                                                                  ^
          122|               then

       … in the left operand of the OR (||) operator
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/buildenv/default.nix:121:41:
          120|               if
          121|                 (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
             |                                         ^
          122|               then

       … in the argument of the not operator
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/buildenv/default.nix:121:19:
          120|               if
          121|                 (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
             |                   ^
          122|               then

       … from call site
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/pkgs/build-support/buildenv/default.nix:121:19:
          120|               if
          121|                 (!drv ? outputSpecified || !drv.outputSpecified) && drv.meta.outputsToInstall or null != null
             |                   ^
          122|               then

       … while calling anonymous lambda
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/types.nix:1061:26:
         1060|             headError = checkDefsForError check loc defs;
         1061|             value = map (x: x.optionalValue.value or x.mergedValue) evals;
             |                          ^
         1062|             valueMeta.list = map (v: v.checkedAndMerged.valueMeta) evals;

       … while evaluating the attribute 'optionalValue.value'
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/modules.nix:1494:41:
         1493|
         1494|     optionalValue = if isDefined then { value = mergedValue; } else { };
             |                                         ^
         1495|   };

       … while calling the 'throw' builtin
         at «github:nixos/nixpkgs/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6?narHash=sha256-NxW4dvb9hbBje56jymYsBWiG0ychvcbDJknuLDnO7zE%3D»/lib/modules.nix:1443:11:
         1442|           in
         1443|           throw "A definition for option `${showOption loc}' is not of type `${type.description}'. Definition values:${showDefs allInvalid}"
             |           ^
         1444|       else if type.emptyValue ? value then

       error: A definition for option `environment.systemPackages."[definition 1-entry 43]"' is not of type `package'. Definition values:
       - In `/nix/store/rn7grzby0l4bc36lvqayk3j0rhj7b4y1-source/configuration.nix': <function, args: {extraJavaOpts?, fetchsvn, fetchurl, gtk3, jre, lib, libxxf86vm, makeWrapper, stdenv, unzip}>
╺━ Exited with 1 Nix error(s) after 8s
Error: Command exited with status ExitStatus(Exited(1))
```
