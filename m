From: "totten" <totten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mysql80: init at 8.0.17
Date: Mon, 05 Aug 2019 21:04:04 +0000
Message-ID: <65221.rc310791349@nixpkgs.nixlore.dev>
In-Reply-To: <65221.rc310383948@nixpkgs.nixlore.dev>
References: <65221@nixpkgs.nixlore.dev> <65221.rc310383948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65221#discussion_r310791349
X-GitHub-Login: totten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
> @@ -0,0 +1,94 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ cmake bison ];
> +
> +  buildInputs = [ boost libedit libevent lz4 ncurses openssl pkgconfig protobuf readline zlib ]
> +     ++ stdenv.lib.optionals stdenv.isDarwin [ perl cctools CoreServices developer_cmds ];
> +
> +  enableParallelBuilding = true;

Thanks for pointing this out. I had just copied it over from `5.7.x.nix`, but it's interesting because (when building 8.0.16 by hand) there were some discrepancies between single-threaded `make` and multi-threaded `make -j2`.

Regardless, since it's not needed, I've removed it.

There may be some connection with the choice of stdenv, so I'll put some more detail in the section about stdenv.
