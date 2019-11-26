From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Tue, 26 Nov 2019 13:05:14 +0000
Message-ID: <74253.rc350728458@nixpkgs.nixlore.dev>
In-Reply-To: <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev> <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#discussion_r350728458
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -0,0 +1,23 @@
> [...]
> +            continue
> +        fi
> +
> +        relativeTarget="${symlinkTarget:${#prefix}}"
> +        echo "rewriting symlink $f to be relative to $prefix"
> +
> +        rm "$f"
> +        ln -rs "$prefix/$relativeTarget" "$f"

~~The `ln` destination should be `"$prefix/$f"`.~~
Never mind, `f` is already absolute. Updated code block below.

To simplify the process this block can be replaced with these `ln` flags:
```bash
        echo "rewriting symlink $f to be relative to $prefix"
        ln -snrf "$symlinkTarget" "$f"
```
as `ln -r` produces the minimal possible relative link.
