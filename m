From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] descent 1 & 2: use assets from gog.com with the dxx-rebirth project
Date: Mon, 12 Feb 2018 15:32:43 +0000
Message-ID: <34611.rc167590654@nixpkgs.nixlore.dev>
In-Reply-To: <34611.rc167589702@nixpkgs.nixlore.dev>
References: <34611@nixpkgs.nixlore.dev> <34611.rc167589702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34611#discussion_r167590654
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/file-rename/default.nix b/pkgs/tools/filesystems/file-rename/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +      --prefix PERL5LIB : $out/lib/perl5/site_perl
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Perl extension for renaming multiple files";
> +    homepage = http://search.cpan.org/~rmbarker;
> +    license = licenses.artistic1;
> +    maintainer = with maintainers; [ peterhoeg ];

Arrghh, yes, it's ```maintainers```. Which ```nix-build``` doesn't notice. Any thoughts on how to catch that locally?
