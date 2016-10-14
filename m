From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Fri, 14 Oct 2016 07:36:22 +0000
Message-ID: <19457.rc83370935@nixpkgs.nixlore.dev>
In-Reply-To: <19457.patch.66113fb0fac7@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.patch.66113fb0fac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r83370935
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

Isn't that something that should go to the upstream?
