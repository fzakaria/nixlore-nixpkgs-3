From: "Ambrevar" <Ambrevar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Guix] msbuild outdated mono dependencies?
Date: Thu, 27 Feb 2020 17:25:56 +0000
Message-ID: <81194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81194
X-GitHub-Login: Ambrevar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package msbuild (the build tool for Mono) for Guix and I essentially copied all the Nix definitions to Guix.  It really helped getting started, so thank you Nix! :)

Now I have a Guix definition that should be ready (https://gitlab.com/nonguix/nonguix/-/blob/wip-mono/nongnu/packages/mono.scm#L348) but it fails at the build stage with

```
Some command line switches were read from the auto-response file "MSBuild.rsp". To disable this file, use the "-noAutoResponse" switch.
/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/eng/../artifacts/mono-msbuild/MSBuild.dll /nologo /bl:/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/log/Release-MONO/ToolsetRestore.binlog /clp:Summary /clp:ErrorsOnly;NoSummary /m /nr:false /p:TreatWarningsAsErrors=true /p:ContinuousIntegrationBuild=true /p:__ToolsetLocationOutputFile=/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/toolset/1.0.0-beta.19372.10.txt /t:__WriteToolsetLocation /v:minimal /warnaserror /tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/toolset/restore.proj
Some command line switches were read from the auto-response file "MSBuild.rsp". To disable this file, use the "-noAutoResponse" switch.
/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/eng/../artifacts/mono-msbuild/MSBuild.dll /nologo -logger:/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/.packages/microsoft.dotnet.arcade.sdk/1.0.0-beta.19372.10/tools/net472/Microsoft.DotNet.Arcade.Sdk.dll /bl:/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/log/Release-MONO/Build.binlog /clp:Summary /m /nr:false /p:TreatWarningsAsErrors=true /p:ContinuousIntegrationBuild=true /p:Configuration=Release-MONO /p:RepoRoot=/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3 /p:Restore=true /p:Build=true /p:Rebuild=false /p:Test=false /p:Pack=false /p:IntegrationTest=false /p:PerformanceTest=false /p:Sign=false /p:Publish=false /p:CreateBootstrap=true /p:DisableNerdbankVersioning=true /p:NuGetPackageVersion=5.2.0-rtm.6067 /p:MSBuildExtensionsPath=/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/eng/../artifacts/mono-msbuild/Extensions /p:MSBuildExtensionsPath32=/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/eng/../artifacts/mono-msbuild/Extensions /p:MSBuildExtensionsPath64=/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/eng/../artifacts/mono-msbuild/Extensions /p:DeterministicSourcePaths=false /v:minimal /warnaserror /tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/.packages/microsoft.dotnet.arcade.sdk/1.0.0-beta.19372.10/tools/Build.proj
Build started 2/27/2020 5:05:20 PM.
Restore completed in 290.32 ms for /tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/.packages/microsoft.dotnet.arcade.sdk/1.0.0-beta.19372.10/tools/Tools.proj.
chmod +x "/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/eng/common/dotnet-install.sh"
/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/mono-msbuild/NuGet.targets(123,5): error : Unable to find package System.Collections.Immutable with version (>= 1.5.0) [/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/src/Build/Microsoft.Build.csproj]
/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/mono-msbuild/NuGet.targets(123,5): error :   - Found 1 version(s) in guix [ Nearest version: 1.2.0 ] [/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/src/Build/Microsoft.Build.csproj]
##vso[task.logissue type=error;sourcepath=/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/mono-msbuild/NuGet.targets;linenumber=123;columnnumber=5;code=;](NETCORE_ENGINEERING_TELEMETRY=Restore) Unable to find package System.Collections.Immutable with version (>= 1.5.0)%0A  - Found 1 version(s) in guix [ Nearest version: 1.2.0 %5D
/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/mono-msbuild/NuGet.targets(123,5): error : Unable to find package System.Reflection.Metadata with version (>= 1.6.0) [/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/src/Build/Microsoft.Build.csproj]
/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/artifacts/mono-msbuild/NuGet.targets(123,5): error :   - Found 1 version(s) in guix [ Nearest version: 1.4.2 ] [/tmp/guix-build-msbuild-16.3.drv-0/msbuild-16.3/src/Build/Microsoft.Build.csproj]
...
```

And many more complaints like this that the packages are outdated.

Looking at https://github.com/mono/msbuild/blob/xplat-master/eng/Packages.props, it seems true that the versions don't match those used by Nix here:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/msbuild/nuget.nix

So how does Nix manage to build msbuild then?
Any idea?

Thanks in advance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81194
