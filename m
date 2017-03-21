From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: enable darwin compatibility
Date: Tue, 21 Mar 2017 07:28:45 +0000
Message-ID: <24139.rc107087638@nixpkgs.nixlore.dev>
In-Reply-To: <24139.rc107065660@nixpkgs.nixlore.dev>
References: <24139@nixpkgs.nixlore.dev> <24139.rc107065660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24139#discussion_r107087638
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
> @@ -102,7 +125,7 @@ stdenv.mkDerivation {
>      -shared
>      ${lib.optionalString developerBuild "-developer-build"}
>      -accessibility
> -    -rpath
> +    -optimized-qmake

Afaik this configure option is for cross-compilation, e.g. raspeberry-pi, etc.
