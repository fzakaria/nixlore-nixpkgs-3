From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Mon, 08 Oct 2018 19:18:37 +0000
Message-ID: <35213.rc223471188@nixpkgs.nixlore.dev>
In-Reply-To: <35213.rc223373272@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev> <35213.rc223373272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#discussion_r223471188
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
> @@ -1,25 +1,28 @@
> [...]
>  
>    src = fetchurl {
>      url = "http://faculty.cse.tamu.edu/davis/SuiteSparse/SuiteSparse-${version}.tar.gz";
> -    sha256 = "1zdn1y0ij6amj7smmcslkqgbqv9yy5cwmbyzqc9v6drzdzllgbpj";
> +    sha256 = "0gcn1xj3z87wpp26gxn11k8073bxv6jswfd8jmddlm64v09rgrlh";
>    };
>  
> +  dontUseCmakeConfigure = true;

Can't say I understand much about these, but if `cmake` is not a build input, it fails to build GraphBLAS.
