From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 11:21:31 +0000
Message-ID: <50835.rc235689969@nixpkgs.nixlore.dev>
In-Reply-To: <50835.rc234961808@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev> <50835.rc234961808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#discussion_r235689969
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -132,27 +138,35 @@ stdenv.mkDerivation rec {
> [...]
> +    # Points to build platform
> +    export GOROOT_BOOTSTRAP=$(readlink -m $(command -v go)/../../share/go)
> +    # The go build actually checks for CC=*/clang and does something different, so we don't
> +    # just want the generic `cc` here.
> +    CC=${if buildPackages.stdenv.isDarwin then
> +        "${buildPackages.stdenv.cc}/bin/clang"
> +      else
> +        "${buildPackages.stdenv.cc}/bin/cc"}

It would be good to establish an interface for all the "cc" packages so we don't have to do that kind of case switching everywhere.

Here we assume that Darwin will always use clang and that all the other platforms will never use clang. I don't think this is necessarily true?

I don't think that we can ask all the "cc" packages to have a `bin/cc` because of the detection tools looking at the executable name. But we could export a `${cc}/.nix-support/set-cc` that `export CC=path/to/cc`. Or have a symlink that could be read. `export CC=$(readlink "${cc}/.nix-support/symlink-to-cc")`.
