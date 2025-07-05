From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 09:53:25 +0000
Message-ID: <371092.rc2187031251@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187031251
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250705095325.d1E50_NOttUhYlRmw2gDhnF1nqi6C7XMIcOji42r4Gg@z>

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -127,11 +127,18 @@ let
> [...]
> +              "musl"
> +              "uclibc"
> +            ])
> +            [
> +              # libsanitizer requires netrom/netrom.h which is not
> +              # available in uclibc.
> +              "--disable-libsanitizer"
> +            ]

Is this a glibc-specific header? Would it be better to disable it on all non-GNU platforms?
