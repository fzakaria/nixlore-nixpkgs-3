From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Wed, 11 Dec 2019 20:09:49 +0000
Message-ID: <73262.rc356809537@nixpkgs.nixlore.dev>
In-Reply-To: <73262.r330810760@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.r330810760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r356809537
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages-builder.sh b/pkgs/development/compilers/dotnet/combine-packages-builder.sh
> @@ -0,0 +1,38 @@
> [...]
> +        ln -sf $sdk/sdk/$sd $out/sdk/
> +    done
> +    # Link NuGetFallbackFolder contents
> +    test -d $sdk/sdk/NuGetFallbackFolder && find $sdk/sdk/NuGetFallbackFolder -type f -exec ln -sf {} $out/sdk/NuGetFallbackFolder/  \;
> +done
> +
> +
> +

```suggestion
```
