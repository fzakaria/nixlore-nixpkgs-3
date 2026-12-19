From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Sat, 19 Dec 2026 19:12:03 +0000
Message-ID: <603906.rc4989509987@nixpkgs.nixlore.dev>
In-Reply-To: <603906.patch.091fc449e831@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.patch.091fc449e831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r4989509987
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219191203.r0veXAmhiDx4SFOXimlIn6BYxWIdz6bGnAssAIMkTmc@z>

> diff --git a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
> @@ -2,7 +2,7 @@
>    <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
>      <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
>    </Target>
> -  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
> +  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen;PrepareForILLink">

[`IlcCompile` doesn't depend on `PrepareForILLink` in .NET 11](https://github.com/dotnet/dotnet/blob/v11.0.101/src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.NETCore.Native.targets#L105-L109). Could we use a separate target with `BeforeTargets="IlcCompile"` instead?
