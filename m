From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl-ApacheTest: mark broken
Date: Sun, 10 Sep 2017 11:07:49 +0000
Message-ID: <29155.rc137946605@nixpkgs.nixlore.dev>
In-Reply-To: <29155.patch.39a7a571fd81@nixpkgs.nixlore.dev>
References: <29155@nixpkgs.nixlore.dev> <29155.patch.39a7a571fd81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29155#discussion_r137946605
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -229,6 +229,10 @@ let self = _self // overrides; _self = with self; {
>        url = mirror://cpan/authors/id/P/PH/PHRED/Apache-Test-1.38.tar.gz;
>        sha256 = "321717f58636ed0aa85cba6d69fc01e2ccbc90ba71ec2dcc2134d8401af65145";
>      };
> +    meta = {
> +      # tests fail
> +      broken = true;
> +

Missing a `}` here.
