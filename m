From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 17:08:07 +0000
Message-ID: <40598.rc188702321@nixpkgs.nixlore.dev>
In-Reply-To: <40598.patch.48ad829ba86c@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.patch.48ad829ba86c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188702321
X-GitHub-Login: aszlig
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

Recursively adding all the `.so` files from a particular runtime dependency is going to also add files like `$dep/lib/somename/plugins/foo.so` to the RPATH. So maybe it's generally a better idea to list shared object files explicitly.
