From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nilfs-utils: force malloc(0) realloc(0) to be valid
Date: Tue, 26 Mar 2019 06:26:22 +0000
Message-ID: <58056.rc268956653@nixpkgs.nixlore.dev>
In-Reply-To: <58056.rc268919148@nixpkgs.nixlore.dev>
References: <58056@nixpkgs.nixlore.dev> <58056.rc268919148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58056#discussion_r268956653
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/nilfs-utils/default.nix b/pkgs/tools/filesystems/nilfs-utils/default.nix
> @@ -35,7 +35,16 @@ stdenv.mkDerivation rec {
> [...]
> +  configureFlags = [
> +    "--with-libmount"
> +    # when cross-compiling we assume that the host system will return a valid
> +    # pointer for calls to malloc(0) or realloc(0)
> +    # https://www.uclibc.org/FAQ.html#gnu_malloc
> +    # https://www.gnu.org/software/autoconf/manual/autoconf.html#index-AC_005fFUNC_005fMALLOC-454
> +    # the upstream source should be patched to avoid needing this
> +    "ac_cv_func_malloc_0_nonnull=yes"

I wonder if it was possible to provide the correct information about the host in a more generic way to autotools, since I have seen this problem with `ac_cv_func_malloc_0_nonnull` in many places.
