From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: add various fixes, re-add ecl support
Date: Wed, 11 Apr 2018 21:10:00 +0000
Message-ID: <38812.rc180899307@nixpkgs.nixlore.dev>
In-Reply-To: <38812.patch.eb119b045a28@nixpkgs.nixlore.dev>
References: <38812@nixpkgs.nixlore.dev> <38812.patch.eb119b045a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38812#discussion_r180899307
X-GitHub-Login: 7c6f434c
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

Do you think disabling a single test is a bad idea? Comments can fall out of sync easier than code…
