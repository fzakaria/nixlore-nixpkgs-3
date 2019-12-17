From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Tue, 17 Dec 2019 16:53:56 +0000
Message-ID: <73262.rc358909083@nixpkgs.nixlore.dev>
In-Reply-To: <73262.rc358906222@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.rc358906222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r358909083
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

The main difference is that it will prefer the contents of the sdk's host and shared directories, this gives a few benefits, mainly closure size, but also more runtimes available:

with revisions, an sdk and runtime of the same version won't increase closure size:
```
[08:35:41] jon@jon-desktop /home/jon/projects/nixpkgs ((ea6469760d3...))
$ nix-shell -p "with import ./. {}; (with dotnetCorePackages; combinePackages { withSdks = [ sdk_2_1 ]; withRuntimes = [ netcore_2_1 ]; cli= sdk_2_1; })"
...
.NET Core runtimes installed:
  Microsoft.AspNetCore.All 2.1.13 [/nix/store/bzpxfv0s02ynh11jral0l0l1lsfsv4z2-dotnet-core-combined/shared/Microsoft.AspNetCore.All]
  Microsoft.AspNetCore.App 2.1.13 [/nix/store/bzpxfv0s02ynh11jral0l0l1lsfsv4z2-dotnet-core-combined/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 2.1.13 [/nix/store/bzpxfv0s02ynh11jral0l0l1lsfsv4z2-dotnet-core-combined/shared/Microsoft.NETCore.App]
...
[nix-shell:/home/jon/projects/nixpkgs]$ nix path-info -Sh /nix/store/bzpxfv0s02ynh11jral0l0l1lsfsv4z2-dotnet-core-combined
/nix/store/bzpxfv0s02ynh11jral0l0l1lsfsv4z2-dotnet-core-combined	 747.2M

$ nix-shell -p "with import ./. {}; (with dotnetCorePackages; combinePackages { withSdks = [ sdk_2_1 ]; withRuntimes = [ ]; cli= sdk_2_1; })"
...
.NET Core runtimes installed:
  Microsoft.AspNetCore.All 2.1.13 [/nix/store/908x63ivkxdfrj4225shsia8jyhyylpj-dotnet-core-combined/shared/Microsoft.AspNetCore.All]
  Microsoft.AspNetCore.App 2.1.13 [/nix/store/908x63ivkxdfrj4225shsia8jyhyylpj-dotnet-core-combined/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 2.1.13 [/nix/store/908x63ivkxdfrj4225shsia8jyhyylpj-dotnet-core-combined/shared/Microsoft.NETCore.App]
...
[nix-shell:/home/jon/projects/nixpkgs]$ nix path-info -Sh /nix/store/908x63ivkxdfrj4225shsia8jyhyylpj-dotnet-core-combined/
/nix/store/908x63ivkxdfrj4225shsia8jyhyylpj-dotnet-core-combined	 747.2M
```
