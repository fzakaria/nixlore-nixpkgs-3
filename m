From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] descent 1 & 2: use assets from gog.com with the dxx-rebirth project
Date: Mon, 12 Feb 2018 15:29:41 +0000
Message-ID: <34611.rc167589702@nixpkgs.nixlore.dev>
In-Reply-To: <34611.patch.646abe9b29ee@nixpkgs.nixlore.dev>
References: <34611@nixpkgs.nixlore.dev> <34611.patch.646abe9b29ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34611#discussion_r167589702
X-GitHub-Login: grahamc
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

`maintainer` isn't a valid meta field, I'm working on a fixup push. This also exposed a bug in ofborg (https://github.com/NixOS/ofborg/issues/73).
