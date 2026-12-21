From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Mon, 21 Dec 2026 04:31:18 +0000
Message-ID: <603906.rc4996984919@nixpkgs.nixlore.dev>
In-Reply-To: <603906.rc4989509987@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.rc4989509987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r4996984919
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221043118.AOx2Oq49NuI5Tj34_NVTqPHlj2MFjBVZpYrwkiU07s4@z>

> diff --git a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
> @@ -2,7 +2,7 @@
>    <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
>      <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
>    </Target>
> -  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
> +  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen;PrepareForILLink">

I'd keep the existing `AfterTargets="Restore"` hook and add a separate target with `BeforeTargets="IlcCompile"`. [MSBuild runs `BeforeTargets` after the target's dependencies](https://learn.microsoft.com/en-us/visualstudio/msbuild/target-build-order?view=visualstudio#determine-the-target-build-order), which should have already [resolved the ILCompiler package](https://github.com/dotnet/dotnet/blob/v11.0.101/src/runtime/src/coreclr/nativeaot/BuildIntegration/Microsoft.DotNet.ILCompiler.SingleEntry.targets#L81-L91) by then.
