From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Mon, 06 Jan 2020 11:07:23 +0000
Message-ID: <74253.rc363250318@nixpkgs.nixlore.dev>
In-Reply-To: <74253.rc359078051@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev> <74253.rc359078051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#discussion_r363250318
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-symlinks-relative.sh b/pkgs/build-support/setup-hooks/make-symlinks-relative.sh
> @@ -0,0 +1,28 @@
> [...]
> +
> +# For every symlink in $output that refers to another file in $output
> +# ensure that the symlink is relative. This removes references to the output
> +# has from the resulting store paths and thus the NAR files.
> +_makeSymlinksRelative() {
> +    local symlinkTarget
> +
> +    if [ -n "${dontRewriteSymlinks}" ]; then

Fixed.
