From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Tue, 17 Dec 2019 16:55:27 +0000
Message-ID: <73262.rc358909946@nixpkgs.nixlore.dev>
In-Reply-To: <73262.rc358906222@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.rc358906222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r358909946
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages-builder.sh b/pkgs/development/compilers/dotnet/combine-packages-builder.sh
> @@ -0,0 +1,36 @@
> [...]
> +        ln -sf $sdk/sdk/$sd $out/sdk/
> +    done
> +    # Link NuGetFallbackFolder contents
> +    test -d $sdk/sdk/NuGetFallbackFolder && find $sdk/sdk/NuGetFallbackFolder -type f -exec ln -sf {} $out/sdk/NuGetFallbackFolder/  \;
> +done
> +
> +# Print installed components
> +$out/bin/dotnet --info

vs the old behavior, it will fail to build without a runtime:

```
$ nix-shell -p "with import ./. {}; (with dotnetCorePackages; combinePackages { withSdks = [ sdk_2_1 ]; withRuntimes = [ netcore_2_1 ]; cli= sdk_2_1; })"
...
.NET Core runtimes installed:
  Microsoft.NETCore.App 2.1.13 [/nix/store/fd2cmglb2vh0rkxbs3h31xm9v83cszfi-dotnet-core-combined/shared/Microsoft.NETCore.App]
...
[nix-shell:/home/jon/projects/nixpkgs]$ nix path-info -Sh /nix/store/fd2cmglb2vh0rkxbs3h31xm9v83cszfi-dotnet-core-combined/
/nix/store/fd2cmglb2vh0rkxbs3h31xm9v83cszfi-dotnet-core-combined	 845.8M

$ nix-shell -p "with import ./. {}; (with dotnetCorePackages; combinePackages { withSdks = [ sdk_2_1 ]; withRuntimes = [ ]; cli= sdk_2_1; })"
these derivations will be built:
  /nix/store/dsdy76rbnd5k62jd56pskx197x0cpgaq-dotnet-core-combined.drv
building '/nix/store/dsdy76rbnd5k62jd56pskx197x0cpgaq-dotnet-core-combined.drv'...
A fatal error occurred, the folder [/nix/store/0pl7pkjx8220yw3h43zjdv5maisrjlp9-dotnet-core-combined/host/fxr] does not exist
builder for '/nix/store/dsdy76rbnd5k62jd56pskx197x0cpgaq-dotnet-core-combined.drv' failed with exit code 131
```
