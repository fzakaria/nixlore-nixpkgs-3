From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Monodevelop fails to build
Date: Sun, 25 Mar 2018 04:18:29 +0000
Message-ID: <37751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37751
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using Nixos-Unstable-Small it fails to upgrade because mono develop fails to build

```
/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/Main.sln (default targets) ->
(Build target) ->
/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/src/addins/MonoDevelop.SourceEditor2/MonoDevelop.SourceEditor.csproj (default targets) ->
/nix/store/y0l3sa7gmk8223ng9hn0clap2yyl1np1-mono-4.0.4.1/lib/mono/4.5/Microsoft.CSharp.targets (CoreCompile target) ->

        gtk-gui/generated.cs(23,17): warning CS0436: The type `Stetic.BinContainer' conflicts with the imported type of same name'. Ignoring the imported type definition
        gtk-gui/generated.cs(11,16): warning CS0436: The type `Stetic.Gui' conflicts with the imported type of same name'. Ignoring the imported type definition
        gtk-gui/generated.cs(85,21): warning CS0436: The type `Stetic.IconLoader' conflicts with the imported type of same name'. Ignoring the imported type definition
        gtk-gui/generated.cs(108,18): warning CS0436: The type `Stetic.ActionGroups' conflicts with the imported type of same name'. Ignoring the imported type definition
        MonoDevelop.SourceEditor.QuickTasks/QuickTaskOverviewMode.cs(673,8): warning CS0618: `Cairo.Context.Color' is obsolete: `Use SetSourceColor method'
        MonoDevelop.SourceEditor/ExtensibleTextEditor.cs(502,17): warning CS0414: The private field `MonoDevelop.SourceEditor.ExtensibleTextEditor.oldOffset' is assigned but its value is never used
        MonoDevelop.SourceEditor/SourceEditorView.cs(1569,51): warning CS0067: The event `MonoDevelop.SourceEditor.SourceEditorView.TextChanged' is never used
        MonoDevelop.SourceEditor.QuickTasks/QuickTaskOverviewMode.cs(79,31): warning CS0414: The private field `MonoDevelop.SourceEditor.QuickTasks.QuickTaskOverviewMode.win81SliderActive' is assigned but its value is never used
        MonoDevelop.SourceEditor.JSon/JSonIndentEngine.cs(40,8): warning CS0414: The private field `MonoDevelop.SourceEditor.JSon.JSonIndentEngine.previousNewline' is assigned but its value is never used

/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/Main.sln (default targets) ->
(Build target) ->
/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/src/addins/MonoDevelop.Debugger/MonoDevelop.Debugger.Tests/MonoDevelop.Debugger.Tests.csproj (default targets) ->
/nix/store/y0l3sa7gmk8223ng9hn0clap2yyl1np1-mono-4.0.4.1/lib/mono/4.5/Microsoft.CSharp.targets (CoreCompile target) ->

        DebugTests.cs(52,10): warning CS0414: The private field `MonoDevelop.Debugger.Tests.DebugTests.TestName' is assigned but its value is never used

/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/Main.sln (default targets) ->
(Build target) ->
/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/src/addins/MonoDevelop.Debugger.Gdb/MonoDevelop.Debugger.Gdb.csproj (default targets) ->
/nix/store/y0l3sa7gmk8223ng9hn0clap2yyl1np1-mono-4.0.4.1/lib/mono/4.5/Microsoft.CSharp.targets (CoreCompile target) ->

        GdbSessionFactory.cs(37,15): warning CS0618: `MonoDevelop.Debugger.IDebuggerEngine' is obsolete: `This interface is going to be removed. Please use MonoDevelop.Debugger.DebuggerEngineBackend'

Errors:

/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/Main.sln (default targets) ->
(Build target) ->
/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/src/core/MonoDevelop.Core/MonoDevelop.Core.csproj (default targets) ->
(BeforeBuild target) ->

        /tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/src/core/MonoDevelop.Core/MonoDevelop.Core.csproj: error : Command '"git" rev-parse HEAD > ../../../build/bin/buildinfo' exited with code: 127.
        /tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/src/core/MonoDevelop.Core/MonoDevelop.Core.csproj: error : Command '"git" rev-parse HEAD > ../../../vcrevision' exited with code: 127.

/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/Main.sln (default targets) ->
(Build target) ->
/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4/src/addins/MonoDevelop.PackageManagement/MonoDevelop.PackageManagement.csproj (default targets) ->
/nix/store/y0l3sa7gmk8223ng9hn0clap2yyl1np1-mono-4.0.4.1/lib/mono/4.5/Microsoft.CSharp.targets (CoreCompile target) ->

        MonoDevelop.PackageManagement/MonoDevelopAggregateRepository.cs(45,24): error CS0506: `MonoDevelop.PackageManagement.MonoDevelopAggregateRepository.LogRepository(NuGet.IPackageRepository, System.Exception)': cannot override inherited member `NuGet.AggregateRepository.LogRepository(NuGet.IPackageRepository, System.Exception)' because it is not marked virtual, abstract or override

         653 Warning(s)
         3 Error(s)

Time Elapsed 00:00:57.7083570
g++  -O2 -fPIC -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -DRAR_SMP -DRARDLL -c blake2s.cpp
make[1]: *** [Makefile:1052: sln_build] Error 1
make[1]: Leaving directory '/tmp/nix-build-monodevelop-5.9.4.5.drv-0/monodevelop-5.9.4'
make: *** [Makefile:581: all-recursive] Error 1
builder for '/nix/store/7q7ill9l8xgwc7bhaj4iy7fhlng8r9yc-monodevelop-5.9.4.5.drv' failed with exit code 2
cannot build derivation '/nix/store/qbi6ry5i8qbhn9hnmc7bxkdb2fqd1jbj-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gyvq706clvy4cnmbg8bv2rr2k03qjf36-nixos-system-subi-18.09pre133654.1e0a60b7380.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gyvq706clvy4cnmbg8bv2rr2k03qjf36-nixos-system-subi-18.09pre133654.1e0a60b7380.drv' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(hyper): `"nixos-18.03pre123638.1258d9a4914"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37751
