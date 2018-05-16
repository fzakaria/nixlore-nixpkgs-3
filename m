From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 17:24:30 +0000
Message-ID: <40598.rc188707263@nixpkgs.nixlore.dev>
In-Reply-To: <40598.rc188702321@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.rc188702321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188707263
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -156,9 +149,21 @@ autoPatchelf() {
> [...]
> +    done < <(find "$prefix" \! -type d \( -name '*.so' -o -name '*.so.*' \) -print0)
> +
> +    # Also add all runtime dependencies
> +    if [ -n "${runtimeDependencies:-}" ]; then
> +        for dep in $runtimeDependencies; do
> +            while IFS='' read -r -d $'\0' file; do
> +                cachedDependencies+=("$file")
> +            done < <(find "$dep/lib" \! -type d \( -name '*.so' -o -name '*.so.*' \) -print0)

This was the old code and the hook is for automatically detecting the .so dependencies instead of listing them in a patchelf command, so I think this use case is legitimate.
