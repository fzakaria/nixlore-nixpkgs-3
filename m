From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: enable darwin compatibility
Date: Tue, 21 Mar 2017 03:20:34 +0000
Message-ID: <24139.rc107065685@nixpkgs.nixlore.dev>
In-Reply-To: <24139.patch.b97dd5f560ce@nixpkgs.nixlore.dev>
References: <24139@nixpkgs.nixlore.dev> <24139.patch.b97dd5f560ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24139#discussion_r107065685
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
> @@ -155,40 +164,75 @@ stdenv.mkDerivation {
>      -${lib.optionalString (buildExamples == false) "no"}make examples
>      -${lib.optionalString (buildTests == false) "no"}make tests
>      -v
> -  '';
> +  '' + lib.optionalString (!stdenv.isDarwin) ''
> +    -no-rpath

You replaced `-rpath` with `-no-rpath`.
