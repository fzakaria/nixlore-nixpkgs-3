From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Altcoins: remove obsolete override, update some altcoins
Date: Mon, 11 Sep 2017 19:51:08 +0000
Message-ID: <29248.rc138173071@nixpkgs.nixlore.dev>
In-Reply-To: <29248.rc138172166@nixpkgs.nixlore.dev>
References: <29248@nixpkgs.nixlore.dev> <29248.rc138172166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29248#discussion_r138173071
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

Sorry, db4 is needed in any case, but there is the optional libqrencode dependency
