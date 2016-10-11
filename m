From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix 'nproc not found' on darwin
Date: Tue, 11 Oct 2016 15:04:16 +0000
Message-ID: <19450.rc82813810@nixpkgs.nixlore.dev>
In-Reply-To: <19450.rc82812127@nixpkgs.nixlore.dev>
References: <19450@nixpkgs.nixlore.dev> <19450.rc82812127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19450#discussion_r82813810
X-GitHub-Login: veprbl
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

I actually wanted to know that myself. Will nix scan for runtime dependency if its derivation is not in buildInputs?
