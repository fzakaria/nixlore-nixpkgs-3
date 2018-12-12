From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: cross-fixes (memcached, opendkim, gdb, tcl, xorg*)
Date: Wed, 12 Dec 2018 01:57:58 +0000
Message-ID: <51893.rc240859317@nixpkgs.nixlore.dev>
In-Reply-To: <51893.patch.c6d83f297df6@nixpkgs.nixlore.dev>
References: <51893@nixpkgs.nixlore.dev> <51893.patch.c6d83f297df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51893#discussion_r240859317
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
> @@ -11,15 +11,15 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ autoreconfHook ];
> +  nativeBuildInputs = [ autoreconfHook perl ];
>  
>    outputs = [ "out" "dev" "man" "doc" ];
>  
>    hardeningDisable = [ "stackprotector" ];
>  
>    # Perl is needed for `cg_annotate'.

Move this comment, too.
