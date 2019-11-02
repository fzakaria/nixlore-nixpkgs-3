From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: Add darwin support
Date: Sat, 02 Nov 2019 12:13:36 +0000
Message-ID: <71318.rc341809119@nixpkgs.nixlore.dev>
In-Reply-To: <71318.patch.c12850a74ce2@nixpkgs.nixlore.dev>
References: <71318@nixpkgs.nixlore.dev> <71318.patch.c12850a74ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318#discussion_r341809119
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -14,21 +20,23 @@ stdenv.mkDerivation rec {
> [...]
>      "--without-openssl-version-check"
>    ];
>  
> +  buildInputs = [ openssl gnutls gmp libxml2 stoken zlib ]
> +    ++ stdenv.lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.PCSC;
>    nativeBuildInputs = [ pkgconfig ];
> -  propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];
> +  propagatedBuildInputs = [ vpnc ];

This are just the vpnc sources, propagating them won't do anything.
