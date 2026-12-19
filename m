From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.dotnet_{10..11}.vmr: use system libraries
Date: Sat, 19 Dec 2026 19:09:55 +0000
Message-ID: <603906.rc4989501989@nixpkgs.nixlore.dev>
In-Reply-To: <603906.patch.778a8246db9a@nixpkgs.nixlore.dev>
References: <603906@nixpkgs.nixlore.dev> <603906.patch.778a8246db9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603906#discussion_r4989501989
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219190955.wDTEARRpxb73yfWby4g9cLTSiNh9_6tXQ3dk9ZWW3HQ@z>

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -90,20 +102,21 @@ writeShellScriptBin "patch-nupkgs" (
> [...]
> -      echo "Patching package $x"
> -      pushd "$x"
> -      sed -i 's: -no_code_signature_warning::g' build/Microsoft.NETCore.Native.targets
> -      sed -i 's:Include="-ld_classic"::g' build/Microsoft.NETCore.Native.Unix.targets
> -      touch .nix-patched-ilcompiler
> -      popd
> +    #
> +      if [[ x == microsoft.dotnet.ilcompiler/* ]]; then

Missing a `$` here:

```suggestion
      if [[ "$x" == microsoft.dotnet.ilcompiler/* ]]; then
```
