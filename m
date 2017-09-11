From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Altcoins: remove obsolete override, update some altcoins
Date: Mon, 11 Sep 2017 19:47:16 +0000
Message-ID: <29248.rc138172166@nixpkgs.nixlore.dev>
In-Reply-To: <29248.patch.31f349dbb453@nixpkgs.nixlore.dev>
References: <29248@nixpkgs.nixlore.dev> <29248.patch.31f349dbb453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29248#discussion_r138172166
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/namecoin.nix b/pkgs/applications/altcoins/namecoin.nix
> @@ -1,20 +1,32 @@
> [...]
> +    sha256 = "17zz0rm3js285w2assxp8blfx830rs0ambcsaqqfli9mnaik3m39";
> +  };
>  
> -  qmakeFlags = [ "USE_UPNP=-" ];
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +  buildInputs = [ openssl db4 boost libtool libuuid
> +                  protobuf libevent ]
> +                  ++ optionals withGui [ qt4 ];

db4 and protobuf are [only needed for the GUI](https://github.com/namecoin/namecoin-core/blob/6e7eb2678e5a12a84a086e8079807094e0db9a74/doc/build-unix.md#dependencies)

There are also some other different dependencies between our versions.
