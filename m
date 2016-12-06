From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Tue, 06 Dec 2016 22:40:52 +0000
Message-ID: <20455.rc91189215@nixpkgs.nixlore.dev>
In-Reply-To: <20455.rc90771658@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev> <20455.rc90771658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#discussion_r91189215
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.6/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.6/qtbase/default.nix
> @@ -54,28 +57,41 @@ stdenv.mkDerivation {
> [...]
>          --replace "@mesa_lib@" "${mesa.out}"
>        substituteInPlace mkspecs/common/linux.conf \
>          --replace "@mesa_lib@" "${mesa.out}" \
>          --replace "@mesa_inc@" "${mesa.dev or mesa}"
> +    '' + lib.optionalString stdenv.isDarwin ''
> +      sed -i \
> +          -e 's|! /usr/bin/xcode-select --print-path >/dev/null 2>&1;|false;|' \
> +          -e 's|! /usr/bin/xcrun -find xcrun >/dev/null 2>&1;|false;|' \

You're looking at a different version of the source than what this commit [downloads](https://github.com/acowley/nixpkgs/blob/c81864fab1d2a0f3896a09ed2a6acd6541ed053c/pkgs/development/libraries/qt-5/5.6/srcs.nix#L38). The line in question is [here](https://github.com/qt/qtbase/blob/v5.6.1/configure#L546). I think this PR has been in review long enough that you're applying it to a newer version than it was written against, so we're not seeing the same things.
