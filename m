From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: add various fixes, re-add ecl support
Date: Wed, 11 Apr 2018 22:05:25 +0000
Message-ID: <38812.rc180912404@nixpkgs.nixlore.dev>
In-Reply-To: <38812.rc180899307@nixpkgs.nixlore.dev>
References: <38812@nixpkgs.nixlore.dev> <38812.rc180899307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38812#discussion_r180912404
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -36,10 +38,43 @@ stdenv.mkDerivation ({
> [...]
> +    })
> +  ];
> +
>    # Failures in the regression test suite won't abort the build process. We run
>    # the suite only so that potential errors show up in the build log. See also:
>    # http://sourceforge.net/tracker/?func=detail&aid=3365831&group_id=4933&atid=104933.
> -  doCheck = true;
> +  doCheck = ecl == null; # one tests in rtest8 fails with ecl

I tried to find the number of the failing test but for some reason couldn't reproduce the failure at all, so now I just enable tests unconditionally.
