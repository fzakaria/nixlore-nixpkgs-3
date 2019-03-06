From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: Make it build on macOS
Date: Wed, 06 Mar 2019 17:32:48 +0000
Message-ID: <56969.rc263052156@nixpkgs.nixlore.dev>
In-Reply-To: <56969.patch.1609f860f58b@nixpkgs.nixlore.dev>
References: <56969@nixpkgs.nixlore.dev> <56969.patch.1609f860f58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56969#discussion_r263052156
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -29,9 +30,10 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ pkgconfig autoreconfHook ];
>    buildInputs =
> -    [ curl gmp python iptables ldns unbound openssl pcsclite ]
> +    [ curl gmp python ldns unbound openssl pcsclite ]
>      ++ optionals enableTNC [ trousers sqlite libxml2 ]
> -    ++ optionals stdenv.isLinux [ systemd.dev pam ]
> +    ++ optionals stdenv.isLinux [ systemd.dev pam iptables ]
> +    ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreFoundation SystemConfiguration ])

CoreFoundation should be provided by stdenv so you should just need SystemConfiguration here.
