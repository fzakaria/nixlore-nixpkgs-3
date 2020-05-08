From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Fri, 08 May 2020 17:25:31 +0000
Message-ID: <86843.rc422269306@nixpkgs.nixlore.dev>
In-Reply-To: <86843.patch.9456522528a1@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev> <86843.patch.9456522528a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#discussion_r422269306
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -1,41 +1,47 @@
> [...]
>  
>    # TODO: if/when we can get all the library packages we depend on to have static versions,
>    # we could use something like (makeStaticLibraries openssl) to enable creation
>    # of statically linked binaries by gsc.
>    buildInputs = [ git autoconf bootstrap openssl ];
>  
> +  # TODO: patch gambit's source so it has the full path to sed, grep, fgrep? Is there more?
> +  runtimeDeps = [ gnused gnugrep ];

Does this actually do anything? I tried to find what would use this in Nixpkgs or Nix and found nothing…
