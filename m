From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Tue, 26 Nov 2019 13:23:59 +0000
Message-ID: <74253.rc350737887@nixpkgs.nixlore.dev>
In-Reply-To: <74253.rc350723856@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev> <74253.rc350723856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#discussion_r350737887
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -0,0 +1,23 @@
> [...]
> +# ensure that the symlink is relative. This removes references to the output
> +# has from the resulting store paths and thus the NAR files.
> +_makeSymlinksRelative() {
> +    local symlinkTarget
> +    local relativeTarget
> +    while IFS= read -r -d $'\0' f; do
> +        symlinkTarget=$(readlink "$f")
> +        if [ "${symlinkTarget:0:${#prefix}}" != "$prefix" ]; then

Thanks! While that technically should never happen within `/nix/store` that might be a good safeguard.

I'll add that to the next version.
