From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix 'nproc not found' on darwin
Date: Tue, 11 Oct 2016 15:12:55 +0000
Message-ID: <19450.rc82815891@nixpkgs.nixlore.dev>
In-Reply-To: <19450.rc82812127@nixpkgs.nixlore.dev>
References: <19450@nixpkgs.nixlore.dev> <19450.rc82812127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19450#discussion_r82815891
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -118,7 +118,7 @@ let
>          ] ++ optionals x11Support [ tcl tk xlibsWrapper libX11 ]
>      )
>      ++ optional zlibSupport zlib
> -    ++ optional stdenv.isDarwin CF;
> +    ++ optionals stdenv.isDarwin [ coreutils CF ];

I personally prefer to be as explicit as possible with `buildInputs` and `propagatedBuildInputs` in order to prevent situations like https://github.com/NixOS/nixpkgs/issues/12300 but its far from common practice in Nixpkgs.
