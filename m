From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Wed, 12 Feb 2020 09:20:46 +0000
Message-ID: <79771.rc378125341@nixpkgs.nixlore.dev>
In-Reply-To: <79771.rc378102780@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.rc378102780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r378125341
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -29,6 +30,12 @@ in stdenv.mkDerivation rec {
>      sha256 = "0ms0zvyxyy3pnx9qwib6zaljyp2b3ixny64xvq3czv3jpr8zf2wh";
>    };
>  
> +  # TODO: Remove these, when a new release gets out
> +  patches = [
> +    (fetchpatch { name = "ucx-1.8-compat-1"; url = "https://github.com/open-mpi/ompi/commit/526775dfd7ad75c308532784de4fb3ffed25458f.patch"; sha256 = "1zfr7ym4303dsnnjqfc1qbnfs0izd8bazxfl57p3dhqsiznd734r"; })

Take a look at the two commit messages:

https://github.com/open-mpi/ompi/commit/526775dfd7ad75c308532784de4fb3ffed25458f
https://github.com/open-mpi/ompi/commit/a3026c016a6a8be379f62585b6ddc070175c8106

The first one adds support and the second replaces the version bound `version > 1.7` with `version >= 1.7`. They are named that way, to make it clear, that they can be removed together.
