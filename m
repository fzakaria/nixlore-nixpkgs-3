From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TimeDate: fix tests that fail as of 2020
Date: Wed, 29 Jan 2020 10:34:53 +0000
Message-ID: <78757.rc372304948@nixpkgs.nixlore.dev>
In-Reply-To: <78757.rc372291459@nixpkgs.nixlore.dev>
References: <78757@nixpkgs.nixlore.dev> <78757.rc372291459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78757#discussion_r372304948
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18720,6 +18720,8 @@ let
>        url = mirror://cpan/authors/id/G/GB/GBARR/TimeDate-2.30.tar.gz;
>        sha256 = "11lf54akr9nbivqkjrhvkmfdgkbhw85sq0q4mak56n6bf542bgbm";
>      };
> +    # https://rt.cpan.org/Public/Bug/Display.html?id=124509
> +    patches = [ ../development/perl-modules/timedate-2020.patch ];

I agree using `fetchPatch` would be better. However let's do this in a separate PR against `master` and cherry-pick it here. Ideally most commits in release branches are just cherry picks.
