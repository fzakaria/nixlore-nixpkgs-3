From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Wed, 07 Dec 2016 00:23:27 +0000
Message-ID: <20455.rc91203450@nixpkgs.nixlore.dev>
In-Reply-To: <20455.rc90771658@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev> <20455.rc90771658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#discussion_r91203450
X-GitHub-Login: matthewbauer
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

Ok, sorry for the confusion!! I had rebased onto master and that seems to be the problem. It looks like this is coming from ca26c4e when it's update to qt5.6.2.
