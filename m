From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] firefox 65
Date: Wed, 23 Jan 2019 18:29:25 +0000
Message-ID: <54505.rc250317656@nixpkgs.nixlore.dev>
In-Reply-To: <54505.patch.5a0116e4c307@nixpkgs.nixlore.dev>
References: <54505@nixpkgs.nixlore.dev> <54505.patch.5a0116e4c307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54505#discussion_r250317656
X-GitHub-Login: vcunat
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

Have you considered not ignoring it and setting `stripPrefix ? stdenv.hostPlatform.isDarwin` ?
