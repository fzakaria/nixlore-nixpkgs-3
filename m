From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.python3: fix build
Date: Sun, 29 Mar 2020 09:28:51 +0000
Message-ID: <83663.rc399770746@nixpkgs.nixlore.dev>
In-Reply-To: <83663.patch.48787531be0b@nixpkgs.nixlore.dev>
References: <83663@nixpkgs.nixlore.dev> <83663.patch.48787531be0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83663#discussion_r399770746
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -262,7 +262,7 @@ in with passthru; stdenv.mkDerivation {
>    # Enforce that we don't have references to the OpenSSL -dev package, which we
>    # explicitly specify in our configure flags above.
>    disallowedReferences =
> -    stdenv.lib.optionals (openssl != null) [ openssl.dev ]
> +    stdenv.lib.optionals (openssl != null && !stdenv.hostPlatform.isMusl) [ openssl.dev ]

I don't like this. It shouldn't be done just when using Musl, but when performing static builds. We need a way to check whether we're creating static builds.
