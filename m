From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 17:27:00 +0000
Message-ID: <40598.rc188708074@nixpkgs.nixlore.dev>
In-Reply-To: <40598.rc188702493@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.rc188702493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188708074
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -156,9 +149,21 @@ autoPatchelf() {
> [...]
> -    cachedDependencies+=(
> -        $(find "$prefix" \! -type d \( -name '*.so' -o -name '*.so.*' \))
> -    )
> +    # This error is ignored, because $prefix is not defined in this script.
> +    # shellcheck disable=SC2154
> +    while IFS='' read -r -d $'\0' file; do
> +        cachedDependencies+=("$file")
> +    done < <(find "$prefix" \! -type d \( -name '*.so' -o -name '*.so.*' \) -print0)

The reason for the while loop is `-print0` which was suggested above. I need to use this way (`done < <(`) instead of `find | while`, because the latter one spawns a subshell and so I'm not able to modify variables (see [SC2030](https://github.com/koalaman/shellcheck/wiki/SC2030))
