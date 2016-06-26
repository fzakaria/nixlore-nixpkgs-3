From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boo language fails to build on HEAD
Date: Sun, 26 Jun 2016 18:40:19 +0000
Message-ID: <16528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16528
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `boo` language fails to build on current HEAD. See [hydra log](http://hydra.nixos.org/build/36650961)
### Steps to reproduce
```
| nix-env -f. -iA boo
installing ‘boo-2013-10-21’
download-from-binary-cache.pl: could not download ‘http://hydra.nixos.org/nix-cache-info’ (Curl error 22)
these derivations will be built:
  /nix/store/kj7jpnzhz1111j581jwvxg7pf6fk002s-boo-2013-10-21.drv
building path(s) ‘/nix/store/fjvbqiwaf79y778q0yg3p47v57rr8byx-boo-2013-10-21’
unpacking sources
unpacking source archive /nix/store/9q90hvnv6s576jvpmsgqk6xp3245ifg3-boo-alpha-src
source root is boo-alpha-src
patching sources
applying patch /nix/store/hxrvnq199dpjkxcpl6chh7cz6nia4sx3-config.patch
patching file default.build
configuring
no configure script, doing nothing
building
NAnt 0.93 (Build 0.93.6019.0; dev; 06/24/2016)
Copyright (C) 2001-2016 Gerry Shaw
http://nant.sourceforge.net

Buildfile: file:///tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/default.build
Target framework: Mono 4.5 Profile
Target(s) specified: all 


init:


sign:

[init mkdir] Creating directory '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build'.

Boo.Lang:

[Boo.Lang csc] Compiling 59 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.dll'.

generate-ast:


Boo.Lang.Ast:


Boo.Lang.Compiler:

[Boo.Lang.Compiler csc] Compiling 566 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.Compiler.dll'.
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Ast/Impl/CustomExpressionImpl.cs(75,8): warn
ing CS0219: The variable `other' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Ast/Impl/ExpressionImpl.cs(63,8): warning CS
0219: The variable `other' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Ast/Impl/LiteralExpressionImpl.cs(63,8): war
ning CS0219: The variable `other' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Ast/Impl/NullLiteralExpressionImpl.cs(75,8):
 warning CS0219: The variable `other' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Ast/Impl/SelfLiteralExpressionImpl.cs(75,8):
 warning CS0219: The variable `other' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Ast/Impl/SuperLiteralExpressionImpl.cs(75,8)
: warning CS0219: The variable `other' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/EmitAssembly.cs(847,10): warning CS021
9: The variable `end' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/StricterErrorChecking.cs(629,8): warni
ng CS0219: The variable `options' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/TypeSystem/Reflection/ExternalGenericMapping
.cs(47,17): warning CS0219: The variable `targetType' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/CompilerParameters.cs(294,69): warning CS061
2: `System.Reflection.Assembly.LoadWithPartialName(string)' is obsolete
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/Generators/GeneratorSkeletonBuilder.cs
(55,59): warning CS0649: Field `Boo.Lang.Compiler.Steps.Generators.GeneratorSkeletonBuilder._generatorItemTypeInferrer' is never assigned to
, and will always have its default value
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/EmitAssembly.cs(80,26): warning CS0414
: The private field `Boo.Lang.Compiler.Steps.EmitAssembly.SerializableAttribute_Constructor' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/EmitAssembly.cs(5466,20): warning CS04
14: The private field `Boo.Lang.Compiler.Steps.EmitAssembly.SREResourceService._asmBuilder' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/ForeignReferenceCollector.cs(152,52): 
warning CS0649: Field `Boo.Lang.Compiler.Steps.ForeignReferenceCollector._uniqueNameProvider' is never assigned to, and will always have its
 default value
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/GenericConstraintsValidator.cs(39,25):
 warning CS0414: The private field `Boo.Lang.Compiler.Steps.GenericConstraintsValidator._node' is assigned but its value is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/NormalizeIterationStatements.cs(114,53
): warning CS0649: Field `Boo.Lang.Compiler.Steps.NormalizeIterationStatements.OrBlockNormalizer._typeSystemServices' is never assigned to, 
and will always have its default value
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/ProcessInheritedAbstractMembers.cs(42,
15): warning CS0169: The private field `Boo.Lang.Compiler.Steps.ProcessInheritedAbstractMembers._depth' is never used
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Steps/ProcessMethodBodies.cs(3995,50): warni
ng CS0649: Field `Boo.Lang.Compiler.Steps.ProcessMethodBodies._genericServices' is never assigned to, and will always have its default value
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/TypeSystem/Services/TypeChecker.cs(8,61): wa
rning CS0649: Field `Boo.Lang.Compiler.TypeSystem.Services.TypeChecker._typeSystemServices' is never assigned to, and will always have its d
efault value
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/TypeSystem/Services/TypeChecker.cs(9,66): wa
rning CS0649: Field `Boo.Lang.Compiler.TypeSystem.Services.TypeChecker._errors' is never assigned to, and will always have its default value
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/TypeSystem/Services/TypeChecker.cs(10,68): w
arning CS0649: Field `Boo.Lang.Compiler.TypeSystem.Services.TypeChecker._warnings' is never assigned to, and will always have its default va
lue
[Boo.Lang.Compiler csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/TypeSystem/Services/TypeSystemServices.cs(89
0,63): warning CS0649: Field `Boo.Lang.Compiler.TypeSystem.TypeSystemServices._typeSystemProvider' is never assigned to, and will always hav
e its default value
[Boo.Lang.Compiler csc] Compilation succeeded - 22 warning(s)

compile-grammar:


Boo.Lang.Parser:

[Boo.Lang.Parser csc] Compiling 126 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.Parser.dll'.
[Boo.Lang.Parser csc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Parser/antlr/antlr.debug/ParserEventSupport.cs(37,28): 
warning CS0414: The private field `antlr.debug.ParserEventSupport.newLineEvent' is assigned but its value is never used
[Boo.Lang.Parser csc] Compilation succeeded - 1 warning(s)

corecs:


booc:

 [booc csc] Compiling 3 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booc.exe'.
     [copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booc'.
[booc copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build'.
[booc copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booc.exe.config'.

Boo.NAnt.Tasks:

[Boo.NAnt.Tasks exec] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/default.build(308,4): Attribute 'useruntimeengine' for <exec ... /> 
is deprecated.  Use the managed attribute and Managed property instead.
[Boo.NAnt.Tasks exec] Boo Compiler version 0.9.7.0 (4.0.4 (Stable 4.0.4.1/5ab4c0d Fri Jun 24 02:30:18 UTC 2016))
[Boo.NAnt.Tasks exec] 5 module(s) processed in 388ms after 48ms of environment setup.

Boo.Lang.Extensions:

[Boo.Lang.Extensions booc] Compiling 25 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.Extensions.dll'.

core:


Boo.Lang.Useful:

[Boo.Lang.Useful booc] Compiling 27 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.Useful.dll'.
[Boo.Lang.Useful booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Useful/IO/Impl/PreProcessorExpressionEvaluator.boo(47,
9): BCW0003: WARNING: Unused local variable 'expr_AST_in'.
[Boo.Lang.Useful booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Useful/IO/Impl/PreProcessorExpressionEvaluator.boo(59,
17): BCW0003: WARNING: Unused local variable 'tmp1_AST_in'.
[Boo.Lang.Useful booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Useful/IO/Impl/PreProcessorExpressionEvaluator.boo(71,
17): BCW0003: WARNING: Unused local variable 'tmp2_AST_in'.
[Boo.Lang.Useful booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Useful/IO/Impl/PreProcessorExpressionEvaluator.boo(83,
17): BCW0003: WARNING: Unused local variable 'tmp3_AST_in'.
[Boo.Lang.Useful booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Useful/IO/Impl/PreProcessorExpressionLexer.boo(70,13):
 BCW0003: WARNING: Unused local variable '_token'.
[Boo.Lang.Useful booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Useful/IO/Impl/PreProcessorExpressionLexer.boo(64,20):
 BCW0012: WARNING: 'System.Collections.Hashtable.constructor(int, single, System.Collections.IHashCodeProvider, System.Collections.IComparer
)' is obsolete. Please use Hashtable(int, float, IEqualityComparer) instead.
[Boo.Lang.Useful booc] 6 warning(s).

booi:

[booi booc] Compiling 6 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booi.exe'.
[booi booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/booi/CompilerParameters.boo(145,13): BCW0003: WARNING: Unused local variab
le 'context'.
[booi booc] 1 warning(s).
[booi copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booi.exe.config'.
     [copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booi'.
 [booi boo] Hello from boo task!
 [booi boo] Framework directory: /nix/store/48sa54mx8rgawid5kzcjmgyg7iayyl0k-mono-4.0.4.1/lib/pkgconfig/../../lib/mono/4.5

Boo.Lang.PatternMatching:

[Boo.Lang.PatternMatching booc] Compiling 6 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.PatternMatching.dll'.

Boo.Lang.Interpreter:

[Boo.Lang.Interpreter booc] Compiling 9 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.Interpreter.dll'.

booish:

[booish booc] Compiling 1 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booish.exe'.
[booish copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booish.exe.config'.
     [copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booish'.

boo-pkgconfig:

[boo-pkgconfig copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/boo.pc'.

Boo.Lang.CodeDom:

[Boo.Lang.CodeDom booc] Compiling 5 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Lang.CodeDom.dll'.

Boo.Microsoft.Build.Tasks:

[Boo.Microsoft.Build.Tasks booc] Compiling 2 files to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/Boo.Microsoft.Build.Tasks.dll
'.
[Boo.Microsoft.Build.Tasks booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Microsoft.Build.Tasks/Booc.boo(163,42): BCE0004: 
Ambiguous reference 'AppendSwitchIfNotNull': Microsoft.Build.Utilities.CommandLineBuilder.AppendSwitchIfNotNull(string, string), Microsoft.B
uild.Utilities.CommandLineBuilder.AppendSwitchIfNotNull(string, Microsoft.Build.Framework.ITaskItem).
[Boo.Microsoft.Build.Tasks booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Microsoft.Build.Tasks/Booc.boo(240,45): BCE0023: 
No appropriate version of 'Microsoft.Build.Utilities.CommandLineBuilder.AppendFileNamesIfNotNull' for the argument list '((Microsoft.Build.F
ramework.ITaskItem), string)' was found.
[Boo.Microsoft.Build.Tasks booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Microsoft.Build.Tasks/Booc.boo(278,28): BCE0060: 
'Boo.Microsoft.Build.Tasks.Booc.LogEventsFromTextOutput(string, Microsoft.Build.Framework.MessageImportance)': no suitable method found to o
verride. Method of same name has been found with incompatible signature(s).
[Boo.Microsoft.Build.Tasks booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Microsoft.Build.Tasks/Booc.boo(323,9): BCE0061: '
Boo.Microsoft.Build.Tasks.Booc.LogEventsFromTextOutput(string, Microsoft.Build.Framework.MessageImportance)' is not an override.
[Boo.Microsoft.Build.Tasks booc] 4 error(s).
[Boo.Microsoft.Build.Tasks booc] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/default.build(396,4):
[Boo.Microsoft.Build.Tasks booc] External Program Failed: /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build/booc.exe (return code was 
127)
[Boo.Microsoft.Build.Tasks copy] Copying 1 File to '/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/build'.

update-vs-env:

[update-vs-env exec] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/default.build(1053,4): Attribute 'useruntimeengine' for <exec ... /> 
is deprecated.  Use the managed attribute and Managed property instead.
[update-vs-env exec] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang/Boo.Lang.csproj
[update-vs-env exec] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Parser/Boo.Lang.Parser.csproj
[update-vs-env exec] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/src/Boo.Lang.Compiler/Boo.Lang.Compiler.csproj
[update-vs-env exec] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/tests/BooCompiler.Tests/BooCompiler.Tests.csproj
[update-vs-env exec] /tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/tests/Boo.Lang.Runtime.Tests/Boo.Lang.Runtime.Tests.csproj
[update-vs-env exec] WARNING: The runtime version supported by this application is unavailable.
[update-vs-env exec] Using default runtime: v4.0.30319

all:


verify-assemblies:


BUILD FAILED - 1 non-fatal error(s), 40 warning(s)

/tmp/nix-build-boo-2013-10-21.drv-0/boo-alpha-src/default.build(119,5):
External Program Failed: pedump (return code was 139)

Total time: 12.7 seconds.

builder for ‘/nix/store/kj7jpnzhz1111j581jwvxg7pf6fk002s-boo-2013-10-21.drv’ failed with exit code 1
error: build of ‘/nix/store/kj7jpnzhz1111j581jwvxg7pf6fk002s-boo-2013-10-21.drv’ failed
zsh: exit 100   nix-env -f. -iA boo
| 
```
## Technical details
- System:

$ nixos-version
16.03.909.f199be0 (Emu)
- Nix version:

$ nix-env --version
nix-env (Nix) 1.11.2
- Nixpkgs version:

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.909.f199be0"

$ nix-instantiate --eval ~/Development/nixpkgs -A lib.nixpkgsVersion
"16.09pre-git"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16528
