From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] postfix/dovecot/nginx/bird: fix cross build
Date: Mon, 10 Dec 2018 23:55:31 +0000
Message-ID: <51848.rc240427568@nixpkgs.nixlore.dev>
In-Reply-To: <51848.patch.a6245e734fc9@nixpkgs.nixlore.dev>
References: <51848@nixpkgs.nixlore.dev> <51848.patch.a6245e734fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51848#discussion_r240427568
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -57,6 +59,21 @@ stdenv.mkDerivation rec {
> [...]
> +    "i_cv_posix_fallocate_works=${if stdenv.isDarwin then "no" else "yes"}"
> +    "i_cv_inotify_works=${if stdenv.isLinux then "yes" else "no"}"
> +    "i_cv_signed_size_t=no"
> +    "i_cv_signed_time_t=yes"
> +    "i_cv_c99_vsnprintf=yes"
> +    "lib_cv_va_copy=yes"
> +    "i_cv_mmap_plays_with_write=yes"
> +    "i_cv_gmtime_max_time_t=${if stdenv.is64bit then "64" else "32"}"

`toString stdenv.hostPlatform.parsed.cpu.bits` I think works for this? (Written off the top of my head, might have a typo.)
