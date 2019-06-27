From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: support running the testsuite.
Date: Thu, 27 Jun 2019 03:08:30 +0000
Message-ID: <63808.rc297960147@nixpkgs.nixlore.dev>
In-Reply-To: <63808.patch.3af8aeef5419@nixpkgs.nixlore.dev>
References: <63808@nixpkgs.nixlore.dev> <63808.patch.3af8aeef5419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63808#discussion_r297960147
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -192,7 +194,9 @@ stdenv.mkDerivation ({
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ texinfo which gettext ]
> -    ++ (optional (perl != null) perl);
> +    ++ (optional (perl != null) perl)
> +    ++ (optional (expect != null) expect)
> +    ++ (optional (expect != null) dejagnu);

should be dejagnu instead of expect. Maybe you could include them only when doCheck = true instead ? or add an assert to make sure expect/dejagnu are not null when doCheck is true.
