From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Wed, 30 Dec 2026 07:14:34 +0000
Message-ID: <598119.rc5095342440@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4816908818@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4816908818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r5095342440
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230071434.Qo_Z8HHwkGPPmAEv25ItHQrcU3KhsPiuvK0OfUq06ug@z>

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -40,7 +40,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      aws-lc
>      openssl
>      sqlite
> -    nettle
> +  ];
> +
> +  # dev-dependencies force crypto-nettle for tests
> +  checkInputs = [ nettle ];

Gone now that sq's tests are disabled on master
