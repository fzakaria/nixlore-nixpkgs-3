From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adrdox: init at v1.0.0
Date: Sun, 09 Jun 2019 11:40:26 +0000
Message-ID: <62739.rc291834840@nixpkgs.nixlore.dev>
In-Reply-To: <62739.patch.232638475d97@nixpkgs.nixlore.dev>
References: <62739@nixpkgs.nixlore.dev> <62739.patch.232638475d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62739#discussion_r291834840
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/adrdox/cross-platform.patch b/pkgs/development/tools/documentation/adrdox/cross-platform.patch
> @@ -0,0 +1,13 @@
> [...]
> + 
> + all:
> + 	#dmd diff.d terminal.d $(LIBDPARSE)
> +-	dmd -m64 doc2.d latex.d cgi.d comment.d stemmer.d dom.d script.d jsvar.d html.d color.d -J. $(LIBDPARSE) -g # -version=std_parser_verbose 
> ++	dmd doc2.d latex.d cgi.d comment.d stemmer.d dom.d script.d jsvar.d html.d color.d -J. $(LIBDPARSE) -g # -version=std_parser_verbose 
> + 	#dmd -of/var/www/dpldocs.info/locate locate.d  dom.d stemmer.d  cgi -J. -version=fastcgi -m64 -debug
> + locate:
> + 	dmd -of/var/www/dpldocs.info/locate locate.d  dom.d stemmer.d  cgi -J. -version=fastcgi -m64 -debug postgres.d database.d -L-L/usr/local/pgsql/lib

Is this patch written by you or did you find it upstream somewhere? Is there an issue upstream to fix this? A patch like this ideally doesn't belong in nixpkgs but should be in upstream.
