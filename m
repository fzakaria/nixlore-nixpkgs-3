From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.GlibObjectIntrospection: needs cairo to build test libs
Date: Sun, 23 Feb 2020 17:58:14 +0000
Message-ID: <68115.rc383025090@nixpkgs.nixlore.dev>
In-Reply-To: <68115.patch.0256aa00616a@nixpkgs.nixlore.dev>
References: <68115@nixpkgs.nixlore.dev> <68115.patch.0256aa00616a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68115#discussion_r383025090
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7212,6 +7212,7 @@ let
>        url = mirror://cpan/authors/id/X/XA/XAOC/Glib-Object-Introspection-0.047.tar.gz;
>        sha256 = "1sk32pcv4ik3sniqbjrz8nlw7f2a76l87wx1rwdjypv6h9pjnrnk";
>      };
> +    buildInputs = [ pkgs.cairo ];

Why not add it to `checkInputs`?
