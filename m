From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Wed, 26 Dec 2018 23:13:35 +0000
Message-ID: <51721.rc244059794@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r244059794
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,80 @@
> [...]
> +    mkdir -p $out/lib
> +    cp ./.libs/* $out/lib
> +    cp ../lib/gawkextlib.h $out/lib
> +
> +    export LDFLAGS="$LDFLAGS -L$out/lib"
> +    declare -a list=("abort" "csv" "errno" "gd" "haru" "json" "lmdb" "mbs" "mpfr" "pgsql" "redis" "select" "xml")
> +    for i in "''${list[@]}" ; do
> +      cd ../$i

Could use `pushd "$i"` and `popd` to change directories
