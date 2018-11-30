From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgpiod: init at 2018-10-07
Date: Fri, 30 Nov 2018 17:01:14 +0000
Message-ID: <51287.rc237930795@nixpkgs.nixlore.dev>
In-Reply-To: <51287.patch.b9090bead664@nixpkgs.nixlore.dev>
References: <51287@nixpkgs.nixlore.dev> <51287.patch.b9090bead664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51287#discussion_r237930795
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    autoconf-archive
> +    automake
> +    libtool
> +    pkgconfig
> +  ];
> +
> +  configurePhase = ''
> +    ./autogen.sh \

Since `autogen.sh` does not anything special here,
I would prefer to not override `configurePhase` and just put
`autoReconfhook` into `nativeBuildInputs`. This has the advantage
that our configurePhase can add some fixes if necessary.
Additionally you can set `configureFlags` to pass `--enable-tools` etc.

https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git/tree/autogen.sh
