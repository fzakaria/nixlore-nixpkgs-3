From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] source2viewer-cli: fix build with .NET 11.0.1, add darwin support
Date: Thu, 24 Dec 2026 19:37:28 +0000
Message-ID: <604962.rc5049650178@nixpkgs.nixlore.dev>
In-Reply-To: <604962.patch.8e22bc9975f3@nixpkgs.nixlore.dev>
References: <604962@nixpkgs.nixlore.dev> <604962.patch.8e22bc9975f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604962#discussion_r5049650178
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224193728.C90VpY46V0__nzzh_z-rjJNre9KzLHDBZi9YVOeyJic@z>

> diff --git a/pkgs/by-name/so/source2viewer-cli/update.sh b/pkgs/by-name/so/source2viewer-cli/update.sh
> @@ -16,6 +16,9 @@ if [[ $new_version == $old_version ]]; then
>      exit 0
>  fi
>  
> +dotnet_version=$(nix-instantiate --eval --raw -A source2viewer-cli.dotnet-runtime.version)
> +
>  [[ $new_version =~ ^[0-9]+\.[0-9]+$ ]] \
>      && update-source-version source2viewer-cli "$new_version" \
> +    && sed -i -E "s/(BundledNETCoreAppPackageVersion\)' ')[^']+/\1$dotnet_version/" "$pkg_file" \

Could we check that the pin matches `$dotnet_version` before running `fetch-deps`? A whitespace change in `package.nix` would cause `sed` to silently skip the update.
