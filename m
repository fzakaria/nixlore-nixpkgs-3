From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cherry-pick ghcjsHEAD upgrade on release-17.09
Date: Mon, 23 Oct 2017 11:14:37 +0000
Message-ID: <30711.c338626434@nixpkgs.nixlore.dev>
In-Reply-To: <30711@nixpkgs.nixlore.dev>
References: <30711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30711#issuecomment-338626434
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the merge Peter.

Unfortunately, while ghcjsHEAD builds successfully, I see that building the Cabal library fails with the following error:

```
$ nix-build -A haskell.packages.ghcjsHEAD.Cabal 
these derivations will be built:
  /nix/store/g90cgklvw93kvmmwmhrrv6d01q5kdsb5-Cabal-1.24.0.0.drv
  /nix/store/2frpnzh46h7h4ci99ybilmdm6c7zvwv4-hscolour-1.24.1.drv
  /nix/store/5fp6f1zh0hbmldi7cs97r3zl3a57jjdm-Cabal-1.24.0.0.drv
building path(s) ‘/nix/store/rrf6746fndm7gf59h5xn4070ll5yrxv6-Cabal-1.24.0.0’, ‘/nix/store/xgzbld64l3jir0g2zjf3n332ki8pcgss-Cabal-1.24.0.0-doc’
setupCompilerEnvironmentPhase
Build with /nix/store/nnpw9xhxqika7bqi477crwcmpwyp899x-ghcjs-0.2.020170323.
unpacking sources
unpacking source archive /nix/store/sq8m0l40c47s7dwji7y91rzzxshmw5rf-ghcjs-boot-106e144-patched/boot/cabal/Cabal
source root is Cabal
patching sources
Run jailbreak-cabal to lift version restrictions on build inputs.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-Cabal-1.24.0.0.drv-0/package.conf.d -build-runner -j8
[ 1 of 84] Compiling Distribution.TestSuite ( Distribution/TestSuite.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/TestSuite.js_o )
[ 2 of 84] Compiling Distribution.Simple.Program.Internal ( Distribution/Simple/Program/Internal.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Internal.js_o )
[ 3 of 84] Compiling Distribution.Simple.PreProcess.Unlit ( Distribution/Simple/PreProcess/Unlit.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/PreProcess/Unlit.js_o )
[ 4 of 84] Compiling Distribution.PackageDescription.Utils ( Distribution/PackageDescription/Utils.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/PackageDescription/Utils.js_o )
[ 5 of 84] Compiling Distribution.GetOpt ( Distribution/GetOpt.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/GetOpt.js_o )
[ 6 of 84] Compiling Distribution.Compat.MonadFail ( Distribution/Compat/MonadFail.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/MonadFail.js_o )
[ 7 of 84] Compiling Distribution.Compat.ReadP ( Distribution/Compat/ReadP.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/ReadP.js_o )
[ 8 of 84] Compiling Distribution.ReadE ( Distribution/ReadE.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/ReadE.js_o )
[ 9 of 84] Compiling Distribution.Text ( Distribution/Text.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Text.js_o )
[10 of 84] Compiling Distribution.Compat.GetShortPathName ( Distribution/Compat/GetShortPathName.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/GetShortPathName.js_o )
[11 of 84] Compiling Distribution.Compat.Exception ( Distribution/Compat/Exception.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/Exception.js_o )
[12 of 84] Compiling Distribution.Compat.Internal.TempFile ( Distribution/Compat/Internal/TempFile.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/Internal/TempFile.js_o )
[13 of 84] Compiling Distribution.Compat.Environment ( Distribution/Compat/Environment.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/Environment.js_o )
[14 of 84] Compiling Distribution.Compat.CreatePipe ( Distribution/Compat/CreatePipe.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/CreatePipe.js_o )
[15 of 84] Compiling Distribution.Compat.CopyFile ( Distribution/Compat/CopyFile.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/CopyFile.js_o )
[16 of 84] Compiling Distribution.Compat.Binary ( Distribution/Compat/Binary.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/Binary.js_o )
[17 of 84] Compiling Distribution.Compat.Semigroup ( Distribution/Compat/Semigroup.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compat/Semigroup.js_o )
[18 of 84] Compiling Distribution.Lex ( Distribution/Lex.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Lex.js_o )
[19 of 84] Compiling Distribution.Simple.CCompiler ( Distribution/Simple/CCompiler.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/CCompiler.js_o )
[20 of 84] Compiling Distribution.ModuleName ( Distribution/ModuleName.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/ModuleName.js_o )
[21 of 84] Compiling Distribution.System ( Distribution/System.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/System.js_o )
[22 of 84] Compiling Distribution.Verbosity ( Distribution/Verbosity.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Verbosity.js_o )
[23 of 84] Compiling Distribution.Version ( Distribution/Version.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Version.js_o )
[24 of 84] Compiling Distribution.License ( Distribution/License.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/License.js_o )
[25 of 84] Compiling Distribution.Package ( Distribution/Package.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Package.js_o )
[26 of 84] Compiling Distribution.Simple.GHC.IPIConvert ( Distribution/Simple/GHC/IPIConvert.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/GHC/IPIConvert.js_o )
[27 of 84] Compiling Distribution.Simple.Utils ( Distribution/Simple/Utils.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Utils.js_o )
[28 of 84] Compiling Distribution.Simple.Program.Find ( Distribution/Simple/Program/Find.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Find.js_o )
[29 of 84] Compiling Distribution.Simple.Program.Types ( Distribution/Simple/Program/Types.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Types.js_o )
[30 of 84] Compiling Distribution.Simple.Program.Run ( Distribution/Simple/Program/Run.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Run.js_o )
[31 of 84] Compiling Distribution.Simple.Program.Builtin ( Distribution/Simple/Program/Builtin.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Builtin.js_o )
[32 of 84] Compiling Distribution.Simple.Program.Db ( Distribution/Simple/Program/Db.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Db.js_o )
[33 of 84] Compiling Distribution.Simple.Program ( Distribution/Simple/Program.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program.js_o )
[34 of 84] Compiling Distribution.Simple.Program.Hpc ( Distribution/Simple/Program/Hpc.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Hpc.js_o )
[35 of 84] Compiling Distribution.Simple.Program.Ld ( Distribution/Simple/Program/Ld.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Ld.js_o )
[36 of 84] Compiling Distribution.Simple.Program.Script ( Distribution/Simple/Program/Script.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Script.js_o )
[37 of 84] Compiling Distribution.Simple.Program.Strip ( Distribution/Simple/Program/Strip.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Strip.js_o )
[38 of 84] Compiling Distribution.Utils.NubList ( Distribution/Utils/NubList.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Utils/NubList.js_o )
[39 of 84] Compiling Language.Haskell.Extension ( Language/Haskell/Extension.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Language/Haskell/Extension.js_o )
[40 of 84] Compiling Distribution.Compiler ( Distribution/Compiler.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Compiler.js_o )
[41 of 84] Compiling Distribution.Simple.InstallDirs ( Distribution/Simple/InstallDirs.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/InstallDirs.js_o )
[42 of 84] Compiling Distribution.PackageDescription ( Distribution/PackageDescription.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/PackageDescription.js_o )
[43 of 84] Compiling Distribution.PackageDescription.Configuration ( Distribution/PackageDescription/Configuration.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/PackageDescription/Configuration.js_o )
[44 of 84] Compiling Distribution.PackageDescription.Check ( Distribution/PackageDescription/Check.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/PackageDescription/Check.js_o )
[45 of 84] Compiling Distribution.ParseUtils ( Distribution/ParseUtils.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/ParseUtils.js_o )
[46 of 84] Compiling Distribution.InstalledPackageInfo ( Distribution/InstalledPackageInfo.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/InstalledPackageInfo.js_o )
[47 of 84] Compiling Distribution.Simple.GHC.IPI642 ( Distribution/Simple/GHC/IPI642.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/GHC/IPI642.js_o )
[48 of 84] Compiling Distribution.Simple.PackageIndex ( Distribution/Simple/PackageIndex.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/PackageIndex.js_o )
[49 of 84] Compiling Distribution.PackageDescription.Parse ( Distribution/PackageDescription/Parse.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/PackageDescription/Parse.js_o )
[50 of 84] Compiling Distribution.Simple.Command ( Distribution/Simple/Command.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Command.js_o )
[51 of 84] Compiling Distribution.Simple.Compiler ( Distribution/Simple/Compiler.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Compiler.js_o )
[52 of 84] Compiling Distribution.Simple.GHC.ImplInfo ( Distribution/Simple/GHC/ImplInfo.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/GHC/ImplInfo.js_o )
[53 of 84] Compiling Distribution.Simple.Program.HcPkg ( Distribution/Simple/Program/HcPkg.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/HcPkg.js_o )
[54 of 84] Compiling Distribution.Simple.Setup ( Distribution/Simple/Setup.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Setup.js_o )
[55 of 84] Compiling Distribution.Simple.LocalBuildInfo ( Distribution/Simple/LocalBuildInfo.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/LocalBuildInfo.js_o )
[56 of 84] Compiling Distribution.Simple.Build.Macros ( Distribution/Simple/Build/Macros.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Build/Macros.js_o )
[57 of 84] Compiling Distribution.Simple.BuildPaths ( Distribution/Simple/BuildPaths.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/BuildPaths.js_o )
[58 of 84] Compiling Distribution.Simple.Build.PathsModule ( Distribution/Simple/Build/PathsModule.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Build/PathsModule.js_o )
[59 of 84] Compiling Distribution.Simple.BuildTarget ( Distribution/Simple/BuildTarget.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/BuildTarget.js_o )
[60 of 84] Compiling Distribution.Simple.Hpc ( Distribution/Simple/Hpc.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Hpc.js_o )
[61 of 84] Compiling Distribution.Simple.Program.Ar ( Distribution/Simple/Program/Ar.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/Ar.js_o )
[62 of 84] Compiling Distribution.Simple.Test.Log ( Distribution/Simple/Test/Log.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Test/Log.js_o )
[63 of 84] Compiling Distribution.Simple.Test.ExeV10 ( Distribution/Simple/Test/ExeV10.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Test/ExeV10.js_o )
[64 of 84] Compiling Distribution.Simple.Test.LibV09 ( Distribution/Simple/Test/LibV09.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Test/LibV09.js_o )
[65 of 84] Compiling Distribution.Simple.PreProcess ( Distribution/Simple/PreProcess.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/PreProcess.js_o )
[66 of 84] Compiling Distribution.Simple.SrcDist ( Distribution/Simple/SrcDist.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/SrcDist.js_o )
[67 of 84] Compiling Distribution.Simple.UserHooks ( Distribution/Simple/UserHooks.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/UserHooks.js_o )
[68 of 84] Compiling Distribution.Simple.Bench ( Distribution/Simple/Bench.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Bench.js_o )
[69 of 84] Compiling Distribution.Simple.Test ( Distribution/Simple/Test.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Test.js_o )
[70 of 84] Compiling Distribution.Simple.HaskellSuite ( Distribution/Simple/HaskellSuite.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/HaskellSuite.js_o )
[71 of 84] Compiling Distribution.Simple.JHC ( Distribution/Simple/JHC.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/JHC.js_o )
[72 of 84] Compiling Distribution.Simple.LHC ( Distribution/Simple/LHC.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/LHC.js_o )
[73 of 84] Compiling Distribution.Simple.Program.GHC ( Distribution/Simple/Program/GHC.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Program/GHC.js_o )
[74 of 84] Compiling Distribution.Simple.GHC.Internal ( Distribution/Simple/GHC/Internal.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/GHC/Internal.js_o )
[75 of 84] Compiling Distribution.Simple.GHC ( Distribution/Simple/GHC.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/GHC.js_o )
[76 of 84] Compiling Distribution.Simple.GHCJS ( Distribution/Simple/GHCJS.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/GHCJS.js_o )
[77 of 84] Compiling Distribution.Simple.UHC ( Distribution/Simple/UHC.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/UHC.js_o )
[78 of 84] Compiling Distribution.Simple.Configure ( Distribution/Simple/Configure.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Configure.js_o )
[79 of 84] Compiling Distribution.Simple.Install ( Distribution/Simple/Install.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Install.js_o )
[80 of 84] Compiling Distribution.Simple.Register ( Distribution/Simple/Register.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Register.js_o )
[81 of 84] Compiling Distribution.Simple.Build ( Distribution/Simple/Build.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Build.js_o )
[82 of 84] Compiling Distribution.Simple.Haddock ( Distribution/Simple/Haddock.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple/Haddock.js_o )
[83 of 84] Compiling Distribution.Simple ( Distribution/Simple.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Distribution/Simple.js_o )
[84 of 84] Compiling Main             ( Setup.hs, /tmp/nix-build-Cabal-1.24.0.0.drv-0/Main.js_o )
Linking Setup.jsexe (Distribution.Compat.Binary,Distribution.Compat.CopyFile,Distribution.Compat.CreatePipe,Distribution.Compat.Environment,Distribution.Compat.Exception,Distribution.Compat.GetShortPathName,Distribution.Compat.Internal.TempFile,Distribution.Compat.MonadFail,Distribution.Compat.ReadP,Distribution.Compat.Semigroup,Distribution.Compiler,Distribution.GetOpt,Distribution.InstalledPackageInfo,Distribution.Lex,Distribution.License,Distribution.ModuleName,Distribution.Package,Distribution.PackageDescription,Distribution.PackageDescription.Check,Distribution.PackageDescription.Configuration,Distribution.PackageDescription.Parse,Distribution.PackageDescription.Utils,Distribution.ParseUtils,Distribution.ReadE,Distribution.Simple,Distribution.Simple.Bench,Distribution.Simple.Build,Distribution.Simple.Build.Macros,Distribution.Simple.Build.PathsModule,Distribution.Simple.BuildPaths,Distribution.Simple.BuildTarget,Distribution.Simple.CCompiler,Distribution.Simple.Command,Distribution.Simple.Compiler,Distribution.Simple.Configure,Distribution.Simple.GHC,Distribution.Simple.GHC.IPI642,Distribution.Simple.GHC.IPIConvert,Distribution.Simple.GHC.ImplInfo,Distribution.Simple.GHC.Internal,Distribution.Simple.GHCJS,Distribution.Simple.Haddock,Distribution.Simple.HaskellSuite,Distribution.Simple.Hpc,Distribution.Simple.Install,Distribution.Simple.InstallDirs,Distribution.Simple.JHC,Distribution.Simple.LHC,Distribution.Simple.LocalBuildInfo,Distribution.Simple.PackageIndex,Distribution.Simple.PreProcess,Distribution.Simple.PreProcess.Unlit,Distribution.Simple.Program,Distribution.Simple.Program.Ar,Distribution.Simple.Program.Builtin,Distribution.Simple.Program.Db,Distribution.Simple.Program.Find,Distribution.Simple.Program.GHC,Distribution.Simple.Program.HcPkg,Distribution.Simple.Program.Hpc,Distribution.Simple.Program.Internal,Distribution.Simple.Program.Ld,Distribution.Simple.Program.Run,Distribution.Simple.Program.Script,Distribution.Simple.Program.Strip,Distribution.Simple.Program.Types,Distribution.Simple.Register,Distribution.Simple.Setup,Distribution.Simple.SrcDist,Distribution.Simple.Test,Distribution.Simple.Test.ExeV10,Distribution.Simple.Test.LibV09,Distribution.Simple.Test.Log,Distribution.Simple.UHC,Distribution.Simple.UserHooks,Distribution.Simple.Utils,Distribution.System,Distribution.TestSuite,Distribution.Text,Distribution.Utils.NubList,Distribution.Verbosity,Distribution.Version,Language.Haskell.Extension,Main)
configuring
configureFlags: --verbose --prefix=/nix/store/rrf6746fndm7gf59h5xn4070ll5yrxv6-Cabal-1.24.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/xgzbld64l3jir0g2zjf3n332ki8pcgss-Cabal-1.24.0.0-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-Cabal-1.24.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/rrf6746fndm7gf59h5xn4070ll5yrxv6-Cabal-1.24.0.0/lib/ghcjs-0.2.020170323/Cabal-1.24.0.0 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests --ghcjs --extra-lib-dirs=/nix/store/mmf625mjrzjx7i0aik0bfsz7f3nim2lw-ghc-8.0.2/lib
Configuring Cabal-1.24.0.0...
Warning: The flag --disable-executable-profiling is deprecated. Please use
--disable-profiling instead.
Warning: cannot determine version of
/nix/store/nnpw9xhxqika7bqi477crwcmpwyp899x-ghcjs-0.2.020170323/bin/ghcjs :
"Linking a.jsexe ()\n"
Setup: The program 'ghcjs' version >=0.1 is required but the version of
/nix/store/nnpw9xhxqika7bqi477crwcmpwyp899x-ghcjs-0.2.020170323/bin/ghcjs
could not be determined.
builder for ‘/nix/store/g90cgklvw93kvmmwmhrrv6d01q5kdsb5-Cabal-1.24.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2frpnzh46h7h4ci99ybilmdm6c7zvwv4-hscolour-1.24.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5fp6f1zh0hbmldi7cs97r3zl3a57jjdm-Cabal-1.24.0.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/5fp6f1zh0hbmldi7cs97r3zl3a57jjdm-Cabal-1.24.0.0.drv’ failed
```

This doesn't happen on `master`.

@cocreate have you seen this before?
