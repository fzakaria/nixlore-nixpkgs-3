From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Wed, 14 Dec 2016 16:50:35 +0000
Message-ID: <21150.rc92437040@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92437040
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ding-libs/default.nix b/pkgs/tools/misc/ding-libs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [ glibc doxygen check ];
> +
> +  preConfigure = ''
> +    configureFlags="--prefix=/ --disable-static"
> +  '';
> +
> +  buildPhase = ''
> +    cd "$NIX_BUILD_TOP/$name-$version"

Same thing about `cd`.
