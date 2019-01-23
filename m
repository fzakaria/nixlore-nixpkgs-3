From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] firefox 65
Date: Wed, 23 Jan 2019 18:54:33 +0000
Message-ID: <54505.rc250326777@nixpkgs.nixlore.dev>
In-Reply-To: <54505.rc250317656@nixpkgs.nixlore.dev>
References: <54505@nixpkgs.nixlore.dev> <54505.rc250317656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54505#discussion_r250326777
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/common.nix b/pkgs/development/libraries/jemalloc/common.nix
> @@ -1,6 +1,13 @@
> [...]
> +{ version, sha256 }:
> +{ stdenv, fetchurl,
> +# By default, jemalloc puts a je_ prefix onto all its symbols on OSX, which
> +# then stops downstream builds (mariadb in particular) from detecting it. This
> +# option should remove the prefix and give us a working jemalloc.
> +# Causes segfaults with some software (ex. rustc), but defaults to true for backward
> +# compatibility. Ignored on non OSX.
> +stripPrefix ? true }:

I have not considered that. I just wanted to keep the diff to the original commit as small as possible. It probably makes sense to do that change thought since the only user is really just rust.
