From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.6: darwin compatibility
Date: Tue, 06 Dec 2016 21:25:00 +0000
Message-ID: <20455.rc91174626@nixpkgs.nixlore.dev>
In-Reply-To: <20455.rc90771658@nixpkgs.nixlore.dev>
References: <20455@nixpkgs.nixlore.dev> <20455.rc90771658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20455#discussion_r91174626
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

What should be "/usr/bin/xcrun -find xcodebuild", and what are you suggesting such a change would fix? The original code is what is written here so changing that part of the `sed` line would just break it, and the quoted code is being entirely excised as it is guarding an error message followed by a call to `exit`, so replacing it with something else won't change the semantics of this branch.
