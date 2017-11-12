From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Sun, 12 Nov 2017 18:34:20 +0000
Message-ID: <30882.rc150418774@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc149078906@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc149078906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r150418774
X-GitHub-Login: bgamari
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

Indeed it should.
