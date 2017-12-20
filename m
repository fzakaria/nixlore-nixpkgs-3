From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libbitcoin: 2.11.0 -> 3.4.0
Date: Wed, 20 Dec 2017 23:35:01 +0000
Message-ID: <32904.rc158163846@nixpkgs.nixlore.dev>
In-Reply-To: <32904.rc158162363@nixpkgs.nixlore.dev>
References: <32904@nixpkgs.nixlore.dev> <32904.rc158162363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32904#discussion_r158163846
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/libbitcoin/libbitcoin-protocol.nix b/pkgs/tools/misc/libbitcoin/libbitcoin-protocol.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1wrlzani3wdjkmxqwjh30i8lg3clrzwcx2di7c9sdpnsbda985gb";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = [ libbitcoin secp256k1 ];
> +  propagatedBuildInputs = [ zeromq ];

Because otherwise when compiling `libbitcoin-client` I get:

```
checking for libbitcoin-protocol >= 3.4.0... no
configure: error: Package requirements (libbitcoin-protocol >= 3.4.0) were not met:
Package 'libzmq', required by 'libbitcoin-protocol', not found
Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.
Alternatively, you may set the environment variables bitcoin_protocol_CFLAGS
and bitcoin_protocol_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
```
