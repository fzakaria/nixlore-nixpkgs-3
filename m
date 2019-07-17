From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: support running the testsuite.
Date: Wed, 17 Jul 2019 08:46:56 +0000
Message-ID: <63808.rc304286549@nixpkgs.nixlore.dev>
In-Reply-To: <63808.rc297960147@nixpkgs.nixlore.dev>
References: <63808@nixpkgs.nixlore.dev> <63808.rc297960147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63808#discussion_r304286549
X-GitHub-Login: FRidh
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

as @teto suggested, add asserts and check against doCheck to append.
