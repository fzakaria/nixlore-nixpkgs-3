From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Thu, 28 Nov 2019 06:49:15 +0000
Message-ID: <74253.rc351613708@nixpkgs.nixlore.dev>
In-Reply-To: <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev> <74253.patch.437b024bc1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#discussion_r351613708
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -0,0 +1,28 @@
> [...]
> +    while IFS= read -r -d $'\0' f; do
> +        symlinkTarget=$(readlink "$f")
> +        if [[ "$symlinkTarget"/ != "$prefix"/* ]]; then
> +            # skip this symlink as it doesn't point to $prefix
> +            continue
> +        fi
> +
> +        if [ ! -e "$symlinkTarget" ]; then

I don't think that is a good idea. A brief look at nixpkgs showed that a bunch of packages point symlinks at `/etc/$foo/` or to `/run/opengl-drivers` and those clearly do not exist in the build sandbox. Expecting every single of those packages to opt out of this is not really a great solution. This should be an incremental change and not a roadblock.
