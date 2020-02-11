From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 12:34:34 +0000
Message-ID: <79771.rc377606850@nixpkgs.nixlore.dev>
In-Reply-To: <79771.rc377523477@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.rc377523477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377606850
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -29,6 +33,14 @@ in stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  # TODO: Remove these, when a new release gets out
> +  # https://github.com/open-mpi/ompi/commit/526775dfd7ad75c308532784de4fb3ffed25458f.patch
> +  # https://github.com/open-mpi/ompi/commit/a3026c016a6a8be379f62585b6ddc070175c8106.patch
> +  patches = [
> +    ./ucx-1.8.patch
> +    ./ucx-1.7.patch

The solution to disable the uct btl seems to be more simple thus I would prefer that one (unless there is a motivation to activate it).
