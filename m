From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Fri, 03 Mar 2017 23:59:11 +0000
Message-ID: <23393.rc104266605@nixpkgs.nixlore.dev>
In-Reply-To: <23393.patch.7c980f5e9c2c@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev> <23393.patch.7c980f5e9c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#discussion_r104266605
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -14,10 +14,14 @@ stdenv.mkDerivation rec {
>  
>    # Perl is needed for `cg_annotate'.
>    # GDB is needed to provide a sane default for `--db-command'.
> -  buildInputs = [ perl ] ++ stdenv.lib.optional (!stdenv.isDarwin) gdb;
> +  buildInputs = [ perl gdb ]  ++ stdenv.lib.optional (stdenv.isDarwin) [ mig dsymutil ];
> +
> +  __impureHostDeps = stdenv.lib.optional (stdenv.isDarwin) [ mig dsymutil ];

Unless I'm mistaken this should be defined in mig and dsymutil, eg. `__impureHostDeps = [ "/usr/bin/dsymutil" ];`
