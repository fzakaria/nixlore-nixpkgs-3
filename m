From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] descent 1 & 2: use assets from gog.com with the dxx-rebirth project
Date: Mon, 12 Feb 2018 15:37:19 +0000
Message-ID: <34611.rc167592044@nixpkgs.nixlore.dev>
In-Reply-To: <34611.rc167589702@nixpkgs.nixlore.dev>
References: <34611@nixpkgs.nixlore.dev> <34611.rc167589702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34611#discussion_r167592044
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

You might be able to put `{ checkMeta = true; }` in your Nixpkgs configuration to catch it, otherwise I'm wanting to be able to let people run all the ofborg meta checks locally. That is a bit of a ways out though. In the mean time, I'd recommend just letting ofborg evaluate the PR before merging :) (if there is an ofborg problem, please ping me)
