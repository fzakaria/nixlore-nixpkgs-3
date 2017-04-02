From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epdfview: Fixed SRC URL; Cosmetic Change
Date: Sun, 02 Apr 2017 18:17:31 +0000
Message-ID: <24568.rc109315824@nixpkgs.nixlore.dev>
In-Reply-To: <24568.patch.07ea7da378fc@nixpkgs.nixlore.dev>
References: <24568@nixpkgs.nixlore.dev> <24568.patch.07ea7da378fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24568#discussion_r109315824
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/epdfview/default.nix b/pkgs/applications/misc/epdfview/default.nix
> @@ -1,14 +1,16 @@
> [...]
> -  name = "epdfview-0.1.8";
> +  name = "epdfview-${version}";
> +  version = "0.1.8";
>  
>    src = fetchurl {
> -    url = "http://trac.emma-soft.com/epdfview/chrome/site/releases/${name}.tar.bz2";
> -    sha256 = "1w7qybh8ssl4dffi5qfajq8mndw7ipsd92vkim03nywxgjp4i1ll";
> +    url = "mirror://debian/epdfview/epdfview_${version}.orig.tar.gz";

I believe you need to include the `/pool/whatever` stuff in the url when using the debian mirrors.
