From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] common-updater-scripts: Support SRI-style hash
Date: Tue, 04 Feb 2020 04:30:07 +0000
Message-ID: <78913.rc374469504@nixpkgs.nixlore.dev>
In-Reply-To: <78913.patch.e4a0953ac701@nixpkgs.nixlore.dev>
References: <78913@nixpkgs.nixlore.dev> <78913.patch.e4a0953ac701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78913#discussion_r374469504
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
> @@ -132,7 +132,19 @@ if [ -n "$newUrl" ]; then
> [...]
> +    # Handle the possible SRI-style hash attribute (in the form ${type}${separator}${hash})
> +    # True SRI uses dash as a separator and only supports base64, whereas Nix’s SRI-style format uses a colon and supports all the same encodings like regular hashes (16/32/64).
> +    # To keep this program reasonably simple, we will upgrade Nix’s format to SRI.
> +    oldHashAlgo="${BASH_REMATCH[1]}"
> +    sri=true
> +elif [[ "$oldHashAlgo" = "null" ]]; then
> +    # Some fetcher functions support SRI-style `hash` attribute in addition to legacy type-specific attributes. When `hash` is used `outputHashAlgo` is null so let’s complain when SRI-style hash value was not detected.
> +    die "Unable to figure out hashng scheme from '$oldHash' in '$attr'!"

```suggestion
    die "Unable to figure out hashing scheme from '$oldHash' in '$attr'!"
```
