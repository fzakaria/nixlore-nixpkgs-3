From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghcjs.cabal-install fails to build
Date: Fri, 04 Nov 2016 21:58:45 +0000
Message-ID: <20173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20173
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Details

the reason I care about this is that I'd like to use stack in conjunction with nix, by installing ghcjs + packages via nix, and then telling stack to use the system-provided ghc (so that I can use tools that only work with stack, e.g. the intero emacs package).

This works fine with ghc, however with ghcjs this approach fails, because stack requires that the system-provided ghc(js) have the Cabal library installed.
```
$ stack build
After installing Cabal, the package id couldn't be found (via ghc-pkg describe Cabal). This shouldn't happen, please report as a bug
```
(note that this isn't really a stack bug - there's no way to expect stack to be able to install Cabal into the system-provided ghcjs in /nix/store)

I can't make this happen, because ghcjs.cabal-install fails to build.

### system
I'm on nixos-unstable. I also tried with the version of nixpkgs pinned by https://github.com/reflex-frp/reflex-platform - same issue there

### Steps to reproduce
```
$ nix-shell -p haskell.packages.ghcjs.cabal-install
these derivations will be built:
  /nix/store/gy1w23iqg7p3k8cgs8gqamm6m50xzwz4-cabal-install-1.24.0.0.drv
building path(s) ‘/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0’
setupCompilerEnvironmentPhase
Build with /nix/store/1yxfyk1dqh8604gq88n155nq5jzml26v-ghcjs-0.2.0.
unpacking sources
unpacking source archive /nix/store/abb1a5z9xfbg5866whbkfh0zp4mzc2fd-cabal-install-1.24.0.0.tar.gz
source root is cabal-install-1.24.0.0
setting SOURCE_DATE_EPOCH to timestamp 1462187709 of file cabal-install-1.24.0.0/tests/UnitTests/Options.hs
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/cabal-install-1.24.0.0/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-cabal-install-1.24.0.0.drv-0/package.conf.d -j4
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-cabal-install-1.24.0.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-cabal-install-1.24.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0/lib/ghcjs-0.2.0/cabal-install-1.24.0.0 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --disable-tests --with-hsc2hs=/nix/store/gvjckn44d3ykm3ch5szh42iipzl6nxzp-ghc-7.10.3/bin/hsc2hs --ghcjs
Configuring cabal-install-1.24.0.0...
Flags chosen: network-uri=True, old-directory=False, old-bytestring=False
Dependency Cabal ==1.24.*: using Cabal-1.24.0.0
Dependency HTTP >=4000.1.5 && <4000.4: using HTTP-4000.3.3
Dependency array >=0.4 && <0.6: using array-0.5.1.0
Dependency async >=2.0 && <3: using async-2.0.1.6
Dependency base >=4.5 && <5: using base-4.8.0.0
Dependency base16-bytestring >=0.1.1 && <0.2: using base16-bytestring-0.1.1.6
Dependency binary >=0.5 && <0.9: using binary-0.7.5.0
Dependency bytestring >=0.10.2 && <1: using bytestring-0.10.6.0
Dependency containers >=0.4 && <0.6: using containers-0.5.6.3
Dependency cryptohash-sha256 ==0.11.*: using cryptohash-sha256-0.11.100.1
Dependency directory ==1.2.*: using directory-1.2.2.0
Dependency filepath >=1.3 && <1.5: using filepath-1.4.0.0
Dependency hackage-security >=0.5.1 && <0.6: using hackage-security-0.5.2.2
Dependency hashable >=1.0 && <2: using hashable-1.2.3.2
Dependency mtl >=2.0 && <3: using mtl-2.2.1
Dependency network ==2.6.*: using network-2.6.3.1
Dependency network-uri ==2.6.*: using network-uri-2.6.1.0
Dependency pretty ==1.1.*: using pretty-1.1.3.2
Dependency process >=1.1.0.2 && <1.5: using process-1.2.3.0
Dependency random >=1 && <1.2: using random-1.1
Dependency stm >=2.0 && <3: using stm-2.4.4
Dependency tar >=0.5.0.3 && <0.6: using tar-0.5.0.3
Dependency time >=1.4 && <1.7: using time-1.5.0.1
Dependency unix >=2.5 && <2.8: using unix-2.7.1.0
Dependency zlib >=0.5.3 && <0.7: using zlib-0.6.1.1
Using Cabal-1.22.5.0 compiled by ghc-7.10
Using compiler: ghcjs-0.2.0
Using install prefix:
/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0
Binaries installed in:
/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0/bin
Libraries installed in:
/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0/lib/ghcjs-0.2.0/cabal-install-1.24.0.0
Private binaries installed in:
/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0/libexec
Data files installed in:
/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0/share/x86_64-linux-ghcjs-0.2.0-ghc7_10_3/cabal-install-1.24.0.0
Documentation installed in:
/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0/share/doc/x86_64-linux-ghcjs-0.2.0-ghc7_10_3/cabal-install-1.24.0.0
Configuration files installed in:
/nix/store/cfwqn3lwlnyhpgaivzg0yxnddjl1bywa-cabal-install-1.24.0.0/etc
No alex found
Using ar found on system at:
/nix/store/d61gfhj50bfrrlvp4jzdxmsap3izsvyc-binutils-2.27/bin/ar
No c2hs found
No cpphs found
Using gcc version 5.4.0 given by user at:
/nix/store/9k8fjm8zs3qnbri9fij7l36rkfks6kd0-gcc-wrapper-5.4.0/bin/gcc
No ghc found
No ghc-pkg found
Using ghcjs version 0.2.0 found on system at:
/nix/store/1yxfyk1dqh8604gq88n155nq5jzml26v-ghcjs-0.2.0/bin/ghcjs
Using ghcjs-pkg version 7.10.3 found on system at:
/nix/store/1yxfyk1dqh8604gq88n155nq5jzml26v-ghcjs-0.2.0/bin/ghcjs-pkg
No greencard found
Using haddock version 2.16.1 found on system at:
/nix/store/1yxfyk1dqh8604gq88n155nq5jzml26v-ghcjs-0.2.0/bin/haddock-ghcjs
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
No hpc found
Using hsc2hs version 0.67 given by user at:
/nix/store/gvjckn44d3ykm3ch5szh42iipzl6nxzp-ghc-7.10.3/bin/hsc2hs
No hscolour found
No jhc found
Using ld found on system at:
/nix/store/9k8fjm8zs3qnbri9fij7l36rkfks6kd0-gcc-wrapper-5.4.0/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.27 found on system at:
/nix/store/d61gfhj50bfrrlvp4jzdxmsap3izsvyc-binutils-2.27/bin/strip
Using tar found on system at:
/nix/store/p6jsf52izfpgb758xvdcw19byj644iak-gnutar-1.29/bin/tar
No uhc found
building
Building cabal-install-1.24.0.0...
Preprocessing executable 'cabal' for cabal-install-1.24.0.0...
[  1 of 106] Compiling Distribution.Client.Glob ( Distribution/Client/Glob.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Glob.js_dyn_o )
[  2 of 106] Compiling Distribution.Client.Utils.Json ( Distribution/Client/Utils/Json.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Utils/Json.js_dyn_o )
[  3 of 106] Compiling Distribution.Client.Utils.LabeledGraph ( Distribution/Client/Utils/LabeledGraph.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Utils/LabeledGraph.js_dyn_o )
[  4 of 106] Compiling Distribution.Client.Dependency.Modular.Version ( Distribution/Client/Dependency/Modular/Version.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Version.js_dyn_o )
[  5 of 106] Compiling Distribution.Client.Dependency.Modular.PSQ ( Distribution/Client/Dependency/Modular/PSQ.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/PSQ.js_dyn_o )
[  6 of 106] Compiling Distribution.Client.Dependency.Modular.Package ( Distribution/Client/Dependency/Modular/Package.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Package.js_dyn_o )
[  7 of 106] Compiling Distribution.Client.PackageUtils ( Distribution/Client/PackageUtils.hs, dist/build/cabal/cabal-tmp/Distribution/Client/PackageUtils.js_dyn_o )
[  8 of 106] Compiling Distribution.Client.Haddock ( Distribution/Client/Haddock.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Haddock.js_dyn_o )
[  9 of 106] Compiling Distribution.Client.Compat.FilePerms ( Distribution/Client/Compat/FilePerms.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Compat/FilePerms.js_dyn_o )
[ 10 of 106] Compiling Distribution.Client.ParseUtils ( Distribution/Client/ParseUtils.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ParseUtils.js_dyn_o )
[ 11 of 106] Compiling Distribution.Client.Compat.Semaphore ( Distribution/Client/Compat/Semaphore.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Compat/Semaphore.js_dyn_o )
[ 12 of 106] Compiling Distribution.Client.Compat.ExecutablePath ( Distribution/Client/Compat/ExecutablePath.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Compat/ExecutablePath.js_dyn_o )
[ 13 of 106] Compiling Distribution.Client.JobControl ( Distribution/Client/JobControl.hs, dist/build/cabal/cabal-tmp/Distribution/Client/JobControl.js_dyn_o )
[ 14 of 106] Compiling Distribution.Client.Compat.Process ( Distribution/Client/Compat/Process.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Compat/Process.js_dyn_o )
[ 15 of 106] Compiling Distribution.Client.Init.Licenses ( Distribution/Client/Init/Licenses.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Init/Licenses.js_dyn_o )
[ 16 of 106] Compiling Distribution.Client.PkgConfigDb ( Distribution/Client/PkgConfigDb.hs, dist/build/cabal/cabal-tmp/Distribution/Client/PkgConfigDb.js_dyn_o )
[ 17 of 106] Compiling Distribution.Client.GZipUtils ( Distribution/Client/GZipUtils.hs, dist/build/cabal/cabal-tmp/Distribution/Client/GZipUtils.js_dyn_o )
[ 18 of 106] Compiling Distribution.Client.World ( Distribution/Client/World.hs, dist/build/cabal/cabal-tmp/Distribution/Client/World.js_dyn_o )
[ 19 of 106] Compiling Distribution.Client.ComponentDeps ( Distribution/Client/ComponentDeps.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ComponentDeps.js_dyn_o )
[ 20 of 106] Compiling Distribution.Client.PackageIndex ( Distribution/Client/PackageIndex.hs, dist/build/cabal/cabal-tmp/Distribution/Client/PackageIndex.js_dyn_o )
[ 21 of 106] Compiling Distribution.Client.Init.Types ( Distribution/Client/Init/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Init/Types.js_dyn_o )
[ 22 of 106] Compiling Distribution.Client.BuildReports.Types ( Distribution/Client/BuildReports/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/BuildReports/Types.js_dyn_o )
[ 23 of 106] Compiling Distribution.Client.Compat.Time ( Distribution/Client/Compat/Time.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Compat/Time.js_dyn_o )
[ 24 of 106] Compiling Paths_cabal_install ( dist/build/autogen/Paths_cabal_install.hs, dist/build/cabal/cabal-tmp/Paths_cabal_install.js_dyn_o )
[ 25 of 106] Compiling Distribution.Client.Utils ( Distribution/Client/Utils.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Utils.js_dyn_o )
[ 26 of 106] Compiling Distribution.Client.FileMonitor ( Distribution/Client/FileMonitor.hs, dist/build/cabal/cabal-tmp/Distribution/Client/FileMonitor.js_dyn_o )
[ 27 of 106] Compiling Distribution.Client.RebuildMonad ( Distribution/Client/RebuildMonad.hs, dist/build/cabal/cabal-tmp/Distribution/Client/RebuildMonad.js_dyn_o )
[ 28 of 106] Compiling Distribution.Client.Win32SelfUpgrade ( Distribution/Client/Win32SelfUpgrade.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Win32SelfUpgrade.js_dyn_o )
[ 29 of 106] Compiling Distribution.Client.Types ( Distribution/Client/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Types.js_dyn_o )
[ 30 of 106] Compiling Distribution.Client.Dependency.Types ( Distribution/Client/Dependency/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Types.js_dyn_o )
[ 31 of 106] Compiling Distribution.Client.HttpUtils ( Distribution/Client/HttpUtils.hs, dist/build/cabal/cabal-tmp/Distribution/Client/HttpUtils.js_dyn_o )
[ 32 of 106] Compiling Distribution.Client.Security.HTTP ( Distribution/Client/Security/HTTP.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Security/HTTP.js_dyn_o )
[ 33 of 106] Compiling Distribution.Client.GlobalFlags ( Distribution/Client/GlobalFlags.hs, dist/build/cabal/cabal-tmp/Distribution/Client/GlobalFlags.js_dyn_o )
[ 34 of 106] Compiling Distribution.Client.FetchUtils ( Distribution/Client/FetchUtils.hs, dist/build/cabal/cabal-tmp/Distribution/Client/FetchUtils.js_dyn_o )
[ 35 of 106] Compiling Distribution.Client.Init.Heuristics ( Distribution/Client/Init/Heuristics.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Init/Heuristics.js_dyn_o )
[ 36 of 106] Compiling Distribution.Client.BuildReports.Anonymous ( Distribution/Client/BuildReports/Anonymous.hs, dist/build/cabal/cabal-tmp/Distribution/Client/BuildReports/Anonymous.js_dyn_o )
[ 37 of 106] Compiling Distribution.Client.PlanIndex ( Distribution/Client/PlanIndex.hs, dist/build/cabal/cabal-tmp/Distribution/Client/PlanIndex.js_dyn_o )
[ 38 of 106] Compiling Distribution.Client.InstallPlan ( Distribution/Client/InstallPlan.hs, dist/build/cabal/cabal-tmp/Distribution/Client/InstallPlan.js_dyn_o )
[ 39 of 106] Compiling Distribution.Client.BuildReports.Storage ( Distribution/Client/BuildReports/Storage.hs, dist/build/cabal/cabal-tmp/Distribution/Client/BuildReports/Storage.js_dyn_o )
[ 40 of 106] Compiling Distribution.Client.Dependency.Modular.Flag ( Distribution/Client/Dependency/Modular/Flag.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Flag.js_dyn_o )
[ 41 of 106] Compiling Distribution.Client.Dependency.Modular.Var ( Distribution/Client/Dependency/Modular/Var.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Var.js_dyn_o )
[ 42 of 106] Compiling Distribution.Client.Dependency.Modular.ConflictSet ( Distribution/Client/Dependency/Modular/ConflictSet.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/ConflictSet.js_dyn_o )
[ 43 of 106] Compiling Distribution.Client.Dependency.Modular.Dependency ( Distribution/Client/Dependency/Modular/Dependency.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Dependency.js_dyn_o )
[ 44 of 106] Compiling Distribution.Client.Dependency.Modular.Tree ( Distribution/Client/Dependency/Modular/Tree.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Tree.js_dyn_o )
[ 45 of 106] Compiling Distribution.Client.Dependency.Modular.Index ( Distribution/Client/Dependency/Modular/Index.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Index.js_dyn_o )
[ 46 of 106] Compiling Distribution.Client.Dependency.Modular.IndexConversion ( Distribution/Client/Dependency/Modular/IndexConversion.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/IndexConversion.js_dyn_o )
[ 47 of 106] Compiling Distribution.Client.Dependency.Modular.Builder ( Distribution/Client/Dependency/Modular/Builder.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Builder.js_dyn_o )
[ 48 of 106] Compiling Distribution.Client.Dependency.Modular.Message ( Distribution/Client/Dependency/Modular/Message.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Message.js_dyn_o )
[ 49 of 106] Compiling Distribution.Client.Dependency.Modular.Log ( Distribution/Client/Dependency/Modular/Log.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Log.js_dyn_o )
[ 50 of 106] Compiling Distribution.Client.Dependency.Modular.Cycles ( Distribution/Client/Dependency/Modular/Cycles.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Cycles.js_dyn_o )
[ 51 of 106] Compiling Distribution.Client.Dependency.Modular.Preference ( Distribution/Client/Dependency/Modular/Preference.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Preference.js_dyn_o )
[ 52 of 106] Compiling Distribution.Client.Dependency.Modular.Configured ( Distribution/Client/Dependency/Modular/Configured.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Configured.js_dyn_o )
[ 53 of 106] Compiling Distribution.Client.Dependency.Modular.Assignment ( Distribution/Client/Dependency/Modular/Assignment.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Assignment.js_dyn_o )
[ 54 of 106] Compiling Distribution.Client.Dependency.Modular.Explore ( Distribution/Client/Dependency/Modular/Explore.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Explore.js_dyn_o )
[ 55 of 106] Compiling Distribution.Client.Dependency.Modular.Validate ( Distribution/Client/Dependency/Modular/Validate.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Validate.js_dyn_o )
[ 56 of 106] Compiling Distribution.Client.Dependency.Modular.Linking ( Distribution/Client/Dependency/Modular/Linking.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Linking.js_dyn_o )
[ 57 of 106] Compiling Distribution.Client.Dependency.Modular.Solver ( Distribution/Client/Dependency/Modular/Solver.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/Solver.js_dyn_o )
[ 58 of 106] Compiling Distribution.Client.Dependency.Modular.ConfiguredConversion ( Distribution/Client/Dependency/Modular/ConfiguredConversion.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular/ConfiguredConversion.js_dyn_o )
[ 59 of 106] Compiling Distribution.Client.Dependency.Modular ( Distribution/Client/Dependency/Modular.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/Modular.js_dyn_o )
[ 60 of 106] Compiling Distribution.Client.Dependency.TopDown.Types ( Distribution/Client/Dependency/TopDown/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/TopDown/Types.js_dyn_o )
[ 61 of 106] Compiling Distribution.Client.Dependency.TopDown.Constraints ( Distribution/Client/Dependency/TopDown/Constraints.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/TopDown/Constraints.js_dyn_o )
[ 62 of 106] Compiling Distribution.Client.Dependency.TopDown ( Distribution/Client/Dependency/TopDown.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency/TopDown.js_dyn_o )
[ 63 of 106] Compiling Distribution.Client.BuildTarget ( Distribution/Client/BuildTarget.hs, dist/build/cabal/cabal-tmp/Distribution/Client/BuildTarget.js_dyn_o )
[ 64 of 106] Compiling Distribution.Client.PackageHash ( Distribution/Client/PackageHash.hs, dist/build/cabal/cabal-tmp/Distribution/Client/PackageHash.js_dyn_o )
[ 65 of 106] Compiling Distribution.Client.ProjectPlanning.Types ( Distribution/Client/ProjectPlanning/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectPlanning/Types.js_dyn_o )
[ 66 of 106] Compiling Distribution.Client.DistDirLayout ( Distribution/Client/DistDirLayout.hs, dist/build/cabal/cabal-tmp/Distribution/Client/DistDirLayout.js_dyn_o )
[ 67 of 106] Compiling Distribution.Client.ProjectPlanOutput ( Distribution/Client/ProjectPlanOutput.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectPlanOutput.js_dyn_o )
[ 68 of 106] Compiling Distribution.Client.Tar ( Distribution/Client/Tar.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Tar.js_dyn_o )
[ 69 of 106] Compiling Distribution.Client.Sandbox.Types ( Distribution/Client/Sandbox/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Sandbox/Types.js_dyn_o )
[ 70 of 106] Compiling Distribution.Client.Run ( Distribution/Client/Run.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Run.js_dyn_o )
[ 71 of 106] Compiling Distribution.Client.Check ( Distribution/Client/Check.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Check.js_dyn_o )
[ 72 of 106] Compiling Distribution.Client.Targets ( Distribution/Client/Targets.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Targets.js_dyn_o )
[ 73 of 106] Compiling Distribution.Client.Dependency ( Distribution/Client/Dependency.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Dependency.js_dyn_o )
[ 74 of 106] Compiling Distribution.Client.ProjectConfig.Types ( Distribution/Client/ProjectConfig/Types.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectConfig/Types.js_dyn_o )
[ 75 of 106] Compiling Distribution.Client.Setup ( Distribution/Client/Setup.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Setup.js_dyn_o )
[ 76 of 106] Compiling Distribution.Client.Config ( Distribution/Client/Config.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Config.js_dyn_o )
[ 77 of 106] Compiling Distribution.Client.Sandbox.PackageEnvironment ( Distribution/Client/Sandbox/PackageEnvironment.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Sandbox/PackageEnvironment.js_dyn_o )
[ 78 of 106] Compiling Distribution.Client.Manpage ( Distribution/Client/Manpage.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Manpage.js_dyn_o )
[ 79 of 106] Compiling Distribution.Client.IndexUtils ( Distribution/Client/IndexUtils.hs, dist/build/cabal/cabal-tmp/Distribution/Client/IndexUtils.js_dyn_o )
[ 80 of 106] Compiling Distribution.Client.SetupWrapper ( Distribution/Client/SetupWrapper.hs, dist/build/cabal/cabal-tmp/Distribution/Client/SetupWrapper.js_dyn_o )
[ 81 of 106] Compiling Distribution.Client.SrcDist ( Distribution/Client/SrcDist.hs, dist/build/cabal/cabal-tmp/Distribution/Client/SrcDist.js_dyn_o )
[ 82 of 106] Compiling Distribution.Client.List ( Distribution/Client/List.hs, dist/build/cabal/cabal-tmp/Distribution/Client/List.js_dyn_o )
[ 83 of 106] Compiling Distribution.Client.Configure ( Distribution/Client/Configure.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Configure.js_dyn_o )
[ 84 of 106] Compiling Distribution.Client.Update ( Distribution/Client/Update.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Update.js_dyn_o )
[ 85 of 106] Compiling Distribution.Client.Fetch ( Distribution/Client/Fetch.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Fetch.js_dyn_o )
[ 86 of 106] Compiling Distribution.Client.Freeze ( Distribution/Client/Freeze.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Freeze.js_dyn_o )
[ 87 of 106] Compiling Distribution.Client.Get ( Distribution/Client/Get.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Get.js_dyn_o )
[ 88 of 106] Compiling Distribution.Client.Init ( Distribution/Client/Init.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Init.js_dyn_o )
[ 89 of 106] Compiling Distribution.Client.GenBounds ( Distribution/Client/GenBounds.hs, dist/build/cabal/cabal-tmp/Distribution/Client/GenBounds.js_dyn_o )
[ 90 of 106] Compiling Distribution.Client.Sandbox.Index ( Distribution/Client/Sandbox/Index.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Sandbox/Index.js_dyn_o )
[ 91 of 106] Compiling Distribution.Client.Sandbox.Timestamp ( Distribution/Client/Sandbox/Timestamp.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Sandbox/Timestamp.js_dyn_o )
[ 92 of 106] Compiling Distribution.Client.InstallSymlink ( Distribution/Client/InstallSymlink.hs, dist/build/cabal/cabal-tmp/Distribution/Client/InstallSymlink.js_dyn_o )
[ 93 of 106] Compiling Distribution.Client.Install ( Distribution/Client/Install.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Install.js_dyn_o )
[ 94 of 106] Compiling Distribution.Client.Sandbox ( Distribution/Client/Sandbox.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Sandbox.js_dyn_o )
[ 95 of 106] Compiling Distribution.Client.Exec ( Distribution/Client/Exec.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Exec.js_dyn_o )
[ 96 of 106] Compiling Distribution.Client.BuildReports.Upload ( Distribution/Client/BuildReports/Upload.hs, dist/build/cabal/cabal-tmp/Distribution/Client/BuildReports/Upload.js_dyn_o )
[ 97 of 106] Compiling Distribution.Client.Upload ( Distribution/Client/Upload.hs, dist/build/cabal/cabal-tmp/Distribution/Client/Upload.js_dyn_o )
[ 98 of 106] Compiling Distribution.Client.ProjectConfig.Legacy ( Distribution/Client/ProjectConfig/Legacy.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectConfig/Legacy.js_dyn_o )
[ 99 of 106] Compiling Distribution.Client.ProjectConfig ( Distribution/Client/ProjectConfig.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectConfig.js_dyn_o )
[100 of 106] Compiling Distribution.Client.ProjectPlanning ( Distribution/Client/ProjectPlanning.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectPlanning.js_dyn_o )
[101 of 106] Compiling Distribution.Client.ProjectBuilding ( Distribution/Client/ProjectBuilding.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectBuilding.js_dyn_o )
[102 of 106] Compiling Distribution.Client.ProjectOrchestration ( Distribution/Client/ProjectOrchestration.hs, dist/build/cabal/cabal-tmp/Distribution/Client/ProjectOrchestration.js_dyn_o )
[103 of 106] Compiling Distribution.Client.CmdConfigure ( Distribution/Client/CmdConfigure.hs, dist/build/cabal/cabal-tmp/Distribution/Client/CmdConfigure.js_dyn_o )
[104 of 106] Compiling Distribution.Client.CmdBuild ( Distribution/Client/CmdBuild.hs, dist/build/cabal/cabal-tmp/Distribution/Client/CmdBuild.js_dyn_o )
[105 of 106] Compiling Distribution.Client.CmdRepl ( Distribution/Client/CmdRepl.hs, dist/build/cabal/cabal-tmp/Distribution/Client/CmdRepl.js_dyn_o )
[106 of 106] Compiling Main             ( Main.hs, dist/build/cabal/cabal-tmp/Main.js_dyn_o )
Linking dist/build/cabal/cabal.jsexe (Distribution.Client.BuildReports.Anonymous,Distribution.Client.BuildReports.Storage,Distribution.Client.BuildReports.Types,Distribution.Client.BuildReports.Upload,Distribution.Client.BuildTarget,Distribution.Client.Check,Distribution.Client.CmdBuild,Distribution.Client.CmdConfigure,Distribution.Client.CmdRepl,Distribution.Client.Compat.ExecutablePath,Distribution.Client.Compat.FilePerms,Distribution.Client.Compat.Process,Distribution.Client.Compat.Semaphore,Distribution.Client.Compat.Time,Distribution.Client.ComponentDeps,Distribution.Client.Config,Distribution.Client.Configure,Distribution.Client.Dependency,Distribution.Client.Dependency.Modular,Distribution.Client.Dependency.Modular.Assignment,Distribution.Client.Dependency.Modular.Builder,Distribution.Client.Dependency.Modular.Configured,Distribution.Client.Dependency.Modular.ConfiguredConversion,Distribution.Client.Dependency.Modular.ConflictSet,Distribution.Client.Dependency.Modular.Cycles,Distribution.Client.Dependency.Modular.Dependency,Distribution.Client.Dependency.Modular.Explore,Distribution.Client.Dependency.Modular.Flag,Distribution.Client.Dependency.Modular.Index,Distribution.Client.Dependency.Modular.IndexConversion,Distribution.Client.Dependency.Modular.Linking,Distribution.Client.Dependency.Modular.Log,Distribution.Client.Dependency.Modular.Message,Distribution.Client.Dependency.Modular.PSQ,Distribution.Client.Dependency.Modular.Package,Distribution.Client.Dependency.Modular.Preference,Distribution.Client.Dependency.Modular.Solver,Distribution.Client.Dependency.Modular.Tree,Distribution.Client.Dependency.Modular.Validate,Distribution.Client.Dependency.Modular.Var,Distribution.Client.Dependency.Modular.Version,Distribution.Client.Dependency.TopDown,Distribution.Client.Dependency.TopDown.Constraints,Distribution.Client.Dependency.TopDown.Types,Distribution.Client.Dependency.Types,Distribution.Client.DistDirLayout,Distribution.Client.Exec,Distribution.Client.Fetch,Distribution.Client.FetchUtils,Distribution.Client.FileMonitor,Distribution.Client.Freeze,Distribution.Client.GZipUtils,Distribution.Client.GenBounds,Distribution.Client.Get,Distribution.Client.Glob,Distribution.Client.GlobalFlags,Distribution.Client.Haddock,Distribution.Client.HttpUtils,Distribution.Client.IndexUtils,Distribution.Client.Init,Distribution.Client.Init.Heuristics,Distribution.Client.Init.Licenses,Distribution.Client.Init.Types,Distribution.Client.Install,Distribution.Client.InstallPlan,Distribution.Client.InstallSymlink,Distribution.Client.JobControl,Distribution.Client.List,Distribution.Client.Manpage,Distribution.Client.PackageHash,Distribution.Client.PackageIndex,Distribution.Client.PackageUtils,Distribution.Client.ParseUtils,Distribution.Client.PkgConfigDb,Distribution.Client.PlanIndex,Distribution.Client.ProjectBuilding,Distribution.Client.ProjectConfig,Distribution.Client.ProjectConfig.Legacy,Distribution.Client.ProjectConfig.Types,Distribution.Client.ProjectOrchestration,Distribution.Client.ProjectPlanOutput,Distribution.Client.ProjectPlanning,Distribution.Client.ProjectPlanning.Types,Distribution.Client.RebuildMonad,Distribution.Client.Run,Distribution.Client.Sandbox,Distribution.Client.Sandbox.Index,Distribution.Client.Sandbox.PackageEnvironment,Distribution.Client.Sandbox.Timestamp,Distribution.Client.Sandbox.Types,Distribution.Client.Security.HTTP,Distribution.Client.Setup,Distribution.Client.SetupWrapper,Distribution.Client.SrcDist,Distribution.Client.Tar,Distribution.Client.Targets,Distribution.Client.Types,Distribution.Client.Update,Distribution.Client.Upload,Distribution.Client.Utils,Distribution.Client.Utils.Json,Distribution.Client.Utils.LabeledGraph,Distribution.Client.Win32SelfUpgrade,Distribution.Client.World,Main,Paths_cabal_install)
Generating manual page dist/build/cabal/cabal.1 ...
Setup: dist/build/cabal/cabal: does not exist
builder for ‘/nix/store/gy1w23iqg7p3k8cgs8gqamm6m50xzwz4-cabal-install-1.24.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/gy1w23iqg7p3k8cgs8gqamm6m50xzwz4-cabal-install-1.24.0.0.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20173
