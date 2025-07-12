From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 12 Jul 2025 10:30:11 +0000
Message-ID: <371092.rc2202499026@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.86ed5ad8fa13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2202499026
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250712103011.cDcLTfmG5GwPeabuANhlfReHQkmXpp5kd6Sg3Hx7RQk@z>

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -274,12 +274,17 @@ let
>        "--with-gnu-as"
>        "--without-gnu-ld"
>      ]
> +    ++ lib.optional (lib.elem targetPlatform.libc [
> +      # mlibc doesn't support libsanitizer yet.
> +      # libsanitizer is extremely fragile, it breaks regularly even on glibc.

It does? Have we seen problems from that?
