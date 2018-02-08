From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rename: addition
Date: Thu, 08 Feb 2018 20:33:07 +0000
Message-ID: <34719.rc167059147@nixpkgs.nixlore.dev>
In-Reply-To: <34719.patch.21cf9d8db011@nixpkgs.nixlore.dev>
References: <34719@nixpkgs.nixlore.dev> <34719.patch.21cf9d8db011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34719#discussion_r167059147
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11884,6 +11884,20 @@ let self = _self // overrides; _self = with self; {
> [...]
> +      url = "mirror://cpan/authors/id/P/PE/PEDERST/${name}.tar.gz";
> +      sha256 = "183ycxqmgl333mngiiwhabr41s6k4vzi3l2fcz9sjdfk217p9i8p";
> +    };
> +    meta = {
> +      description = "Bulk rename files according to a Perl rewrite expression";
> +      homepage = http://search.cpan.org/~pederst/rename-1.9/bin/rename.PL;
> +      maintainers = with maintainers; [ mkg ];
> +      license = "unknown";

This should be

    license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];

according to the [LICENSE](https://github.com/pstray/rename/blob/master/LICENSE) file in the repo.
