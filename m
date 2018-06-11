From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: fix 'locale' path
Date: Mon, 11 Jun 2018 17:06:59 +0000
Message-ID: <41843.rc194477035@nixpkgs.nixlore.dev>
In-Reply-To: <41843.rc194432898@nixpkgs.nixlore.dev>
References: <41843@nixpkgs.nixlore.dev> <41843.rc194432898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41843#discussion_r194477035
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -9,6 +9,13 @@ buildPythonPackage rec {
>      sha256 = "02qkfpykbq35id8glfgwc38yc430427yd05z1wc5cnld8zgicmgi";
>    };
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      locale = "${glibc.bin}/bin/locale";

> so if you can use "unixtools.locale" here that would be more portable. we will eventually add more implementations - right now it is just the glibc one.

@matthewbauer `unixtools.locale` doesn't seem to exist currently, or am I'm missing something obvious? ;-)

> The tool maybe kinda works--IIRC there's some environment variable to set that tells musl where to look? Honestly not sure :).

@dtzWill looks like that might be [`MUSL_LOCPATH` for `musl-locales`](https://gitlab.com/rilian-la-te/musl-locales/blob/master/locale.c#L107), similar to `LOCALE_ARCHIVE` for `glibc`. But I'm not sure if it's the same when running applications linked against musl…
