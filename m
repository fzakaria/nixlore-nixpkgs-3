From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slic3r-prusa3d: 1.40.1 -> 1.41.0
Date: Tue, 02 Oct 2018 19:43:59 +0000
Message-ID: <44077.rc222086736@nixpkgs.nixlore.dev>
In-Reply-To: <44077.rc222018697@nixpkgs.nixlore.dev>
References: <44077@nixpkgs.nixlore.dev> <44077.rc222018697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44077#discussion_r222086736
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slic3r/prusa3d.nix b/pkgs/applications/misc/slic3r/prusa3d.nix
> @@ -72,8 +79,18 @@ stdenv.mkDerivation rec {
> [...]
>    prePatch = ''
> +    # In nix ioctls.h isn't available from the standard kernel-headers package
> +    # on other distributions. As the copy in glibc seems to be identical to the
> +    # one in the kernel, we use that one instead.
>      sed -i 's|"/usr/include/asm-generic/ioctls.h"|<asm-generic/ioctls.h>|g' xs/src/libslic3r/GCodeSender.cpp
> +
> +    # PERL_VENDORARCH and PERL_VENDORLIB aren't detected correctly by the build
> +    # system, so we have to override them

I've amended the comments to hopefully clarify the issue
