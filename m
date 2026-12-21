From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Mon, 21 Dec 2026 14:32:27 +0000
Message-ID: <603906.rc5002707976@nixpkgs.nixlore.dev>
In-Reply-To: <603906.rc4989509987@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.rc4989509987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r5002707976
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221143227.1xAYFQKPvwEfkYcO6F22HnKlBmyxwNd5xaAsJSiQOwE@z>

> diff --git a/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj b/pkgs/development/compilers/dotnet/source/patch-restored-packages.proj
> @@ -2,7 +2,7 @@
>    <Target Name="PatchIlasm" AfterTargets="ResolveIlToolPaths">
>      <Exec Command="patch-nupkgs '$(NUGET_PACKAGES)' 2>&amp;1"/>
>    </Target>
> -  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen">
> +  <Target Name="PatchCrossgen" AfterTargets="Restore;_PrepareForReadyToRunCompilation;PrepareForCrossGen;PrepareForILLink">

I guess there would only be a problem if another `BeforeTargets="IlcCompile"` was used to do the restore?

Ideally we'd have a way to hook into package installation globally.
