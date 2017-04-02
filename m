From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epdfview: Fixed SRC URL; Cosmetic Change
Date: Sun, 02 Apr 2017 17:55:37 +0000
Message-ID: <24568.rc109315200@nixpkgs.nixlore.dev>
In-Reply-To: <24568.patch.07ea7da378fc@nixpkgs.nixlore.dev>
References: <24568@nixpkgs.nixlore.dev> <24568.patch.07ea7da378fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24568#discussion_r109315200
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/epdfview/default.nix b/pkgs/applications/misc/epdfview/default.nix
> @@ -4,11 +4,12 @@ stdenv.mkDerivation rec {
>    name = "epdfview-0.1.8";
>  
>    src = fetchurl {
> -    url = "http://trac.emma-soft.com/epdfview/chrome/site/releases/${name}.tar.bz2";
> -    sha256 = "1w7qybh8ssl4dffi5qfajq8mndw7ipsd92vkim03nywxgjp4i1ll";
> +    url = "http://http.debian.net/debian/pool/main/e/epdfview/epdfview_0.1.8.orig.tar.gz";

Consider using `mirror://debian` instead. Also, consider factoring out the version.
