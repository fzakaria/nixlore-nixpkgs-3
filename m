From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Sun, 20 Dec 2026 23:55:13 +0000
Message-ID: <603906.rc4995690381@nixpkgs.nixlore.dev>
In-Reply-To: <603906.rc4989509987@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.rc4989509987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r4995690381
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220235513.DKKfLVod1UWP3VX_iZ7sPbQDCRUNefPa0KT3o9InAe4@z>

> diff --git a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
> @@ -2,7 +2,7 @@
>    <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
>      <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
>    </Target>
> -  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
> +  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen;PrepareForILLink">

I think the problem with `BeforeTargets` is making sure it runs after restore is completed.
