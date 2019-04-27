From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 27 Apr 2019 09:01:51 +0000
Message-ID: <59999.rc279148928@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r279148928
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/java/canonicalize-jar.sh b/pkgs/build-support/java/canonicalize-jar.sh
> @@ -0,0 +1,28 @@
> [...]
> +    # Sets all timestamps to Jan 1 1980, the earliest mtime zips support.
> +    find -- "$input-tmp" -exec touch -t 198001010000.00 {} +
> +    rm "$input"
> +    pushd "$input-tmp" 2>/dev/null
> +    # -q|--quiet, -r|--recurse-paths
> +    # -o|--latest-time: canonicalizes overall archive mtime
> +    # -X|--no-extra: don't store platform-specific extra file attribute fields
> +    @zip@ -qroX "$outer/tmp-out.jar" . 2> /dev/null

Could use the `-m` option and have
```sh
@zip@ -qroXm "$outer/tmp-out.jar" "$input" 2> /dev/null
```
perhaps? Then could remove the `mv "$outer/tmp-out.jar" "$input"` below and change `rm -rf "$input-tmp"` to `rmdir "$input-tmp"`.
