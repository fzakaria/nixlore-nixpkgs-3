From: "dipinhora" <dipinhora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 2016-07-26 -> 0.5.1
Date: Fri, 14 Oct 2016 15:43:24 +0000
Message-ID: <19457.rc83448436@nixpkgs.nixlore.dev>
In-Reply-To: <19457.rc83370935@nixpkgs.nixlore.dev>
References: <19457@nixpkgs.nixlore.dev> <19457.rc83370935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19457#discussion_r83448436
X-GitHub-Login: dipinhora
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

It's only used for testing on CI and CI has libraries in the standard unix locations. We need it because in nix the libraries (pcre2/crypto/ssl) are not in standard unix locations.

I'll see if I can get upstream to accept the change but this would still be needed for the current release. I'll update to a newer release and remove this logic from the nix expression at that time.
