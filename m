From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Fri, 17 Jan 2020 14:02:54 +0000
Message-ID: <73262.rc367949531@nixpkgs.nixlore.dev>
In-Reply-To: <73262.rc358906222@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev> <73262.rc358906222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#discussion_r367949531
X-GitHub-Login: baracoder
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

As mentioned further down, I have replaced the custom build script with a library function: `buildEnv`, which seams to work well.
