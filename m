From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Fri, 14 Oct 2016 15:51:21 +0000
Message-ID: <19457.rc83449982@nixpkgs.nixlore.dev>
In-Reply-To: <19457.rc83370935@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.rc83370935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r83449982
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -1,54 +1,88 @@
> [...]
> +
> +    for file in `grep -irl '/usr/local/opt/libressl/lib' ./*`; do
> +      substituteInPlace $file  --replace '/usr/local/opt/libressl/lib' "${stdenv.lib.getLib libressl}/lib"
> +    done
> +
> +    # Fix ponypath issue
> +    substituteInPlace Makefile \
> +        --replace "PONYPATH=." "PONYPATH=.:\$(PONYPATH)"

:+1: I was just wondering if it's something that can be useful not only in nix.
