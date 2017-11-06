From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 13:33:19 +0000
Message-ID: <30882.rc149078906@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r149078906
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
> @@ -15,12 +15,12 @@ stdenv.mkDerivation rec {
> [...]
>      "PREFIX=\${out}"
> -    "CC=gcc"
> -    "AS=as"
> -    "LD=ld"
> -    "AR=ar"
> -    "RANLIB=ranlib"
> -    "OBJCOPY=objcopy"
> +    "CC=${stdenv.cc.prefix}gcc"

Shouldn't this be `cc` instead of `gcc` to be more clang-friendly?
