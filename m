From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: add uefi support
Date: Tue, 05 May 2020 02:11:39 +0000
Message-ID: <85094.rc419829138@nixpkgs.nixlore.dev>
In-Reply-To: <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
References: <85094@nixpkgs.nixlore.dev> <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85094#discussion_r419829138
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -48,6 +50,10 @@ stdenv.mkDerivation {
>      # fix tests
>      substituteInPlace tests/unittest/include/unittest/unittest.h \
>        --replace /usr/include/ ""
> +
> +    # Hack to get `gcc -m32' to work without having 32-bit Glibc headers.
> +    mkdir gnu-efi/inc/ia32/gnu

Is it possible to use gnu-efi from the nixpkgs package instead of a submodule?
