From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Thu, 02 Mar 2017 19:39:55 +0000
Message-ID: <23393.rc104012177@nixpkgs.nixlore.dev>
In-Reply-To: <23393.patch.7c980f5e9c2c@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev> <23393.patch.7c980f5e9c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#discussion_r104012177
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -14,10 +14,14 @@ stdenv.mkDerivation rec {
> [...]
>    # Perl is needed for `cg_annotate'.
>    # GDB is needed to provide a sane default for `--db-command'.
> -  buildInputs = [ perl ] ++ stdenv.lib.optional (!stdenv.isDarwin) gdb;
> +  buildInputs = [ perl gdb ]  ++ stdenv.lib.optional (stdenv.isDarwin) [ mig dsymutil ];
>  
>    enableParallelBuilding = true;
>  
> +  patches = if stdenv.isDarwin

`stdenv.lib.optional` is a bit nicer
