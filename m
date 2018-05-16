From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auto-patchelf: Various fixes
Date: Wed, 16 May 2018 17:22:08 +0000
Message-ID: <40598.rc188706542@nixpkgs.nixlore.dev>
In-Reply-To: <40598.rc188700369@nixpkgs.nixlore.dev>
References: <40598@nixpkgs.nixlore.dev> <40598.rc188700369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40598#discussion_r188706542
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
> @@ -4,23 +4,22 @@ gatherLibraries() {
> [...]
> -    ' -- {} +
> +    while IFS='' read -r -d $'\0' file; do
> +        mimeType="$(file -b -N --mime-type "$file")"
> +        if [ "$mimeType" = application/x-executable ] || \
> +            [ "$mimeType" = application/x-sharedlib ]; then
> +            echo "$file"
> +        fi
> +    done < <(find "$1" -type f -print0)

When a dependency wasn't found at all, the exact error was:

```
--: line 5: echo: write error: Broken pipe
```

Repeated about 20 times
