From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Tue, 17 Dec 2019 16:48:54 +0000
Message-ID: <73262.rc358906222@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r358906222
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

this is what I came up with:
```
source $stdenv/setup

# enumerate the child directories, and link their children
linkSubDirectories() {
    local sourceDir=$1
    local destDir=$2

    for h in `ls $sourceDir`; do
        mkdir -p $destDir/$h
        ln -sf  $sourceDir/$h/* $destDir/$h
    done
}

mkdir -p $out/bin

# CLI will follow real path, so we have to copy it
cp $cli/dotnet $out/
ln -s $out/dotnet $out/bin/

# Create runtime & host links
for runtime in $runtimes; do
    linkSubDirectories $runtime/host $out/host
    linkSubDirectories $runtime/shared $out/shared
done

# Link SDKs
mkdir -p $out/{sdk,host,shared,packs,templates,sdk/NuGetFallbackFolder}
for sdk in $sdks; do
    ln -sf $sdk/templates/* $out/templates/
    ln -sf $sdk/packs/* $out/packs/
    for sd in `ls $sdk/sdk`; do
        [ "$sd" = "NuGetFallbackFolder" ] && continue
        ln -sf $sdk/sdk/$sd $out/sdk/
    done
    linkSubDirectories $sdk/shared $out/shared
    linkSubDirectories $sdk/host $out/host
    # Link NuGetFallbackFolder contents
    test -d $sdk/sdk/NuGetFallbackFolder && find $sdk/sdk/NuGetFallbackFolder -type f -exec ln -sf {} $out/sdk/NuGetFallbackFolder/  \;
done

# Print installed components
$out/bin/dotnet --info
```
