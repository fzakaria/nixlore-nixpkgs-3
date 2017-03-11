From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable darwin build
Date: Sat, 11 Mar 2017 17:01:43 +0000
Message-ID: <23393.rc105537503@nixpkgs.nixlore.dev>
In-Reply-To: <23393.rc105537387@nixpkgs.nixlore.dev>
References: <23393@nixpkgs.nixlore.dev> <23393.rc105537387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23393#discussion_r105537503
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -14,11 +14,13 @@ stdenv.mkDerivation rec {
>  
>    # Perl is needed for `cg_annotate'.
>    # GDB is needed to provide a sane default for `--db-command'.
> -  buildInputs = [ perl ] ++ stdenv.lib.optional (!stdenv.isDarwin) gdb;
> +  buildInputs = [ perl gdb ]  ++ stdenv.lib.optional (stdenv.isDarwin) [ bootstrap_cmds xnu ];

Thx for the hint, i updated the changeset to be more optionals nice :)
