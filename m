From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 12:32:54 +0000
Message-ID: <79771.rc377606106@nixpkgs.nixlore.dev>
In-Reply-To: <79771.rc377522122@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.rc377522122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377606106
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -29,6 +33,14 @@ in stdenv.mkDerivation rec {
>      sha256 = "0ms0zvyxyy3pnx9qwib6zaljyp2b3ixny64xvq3czv3jpr8zf2wh";
>    };
>  
> +  # TODO: Remove these, when a new release gets out
> +  # https://github.com/open-mpi/ompi/commit/526775dfd7ad75c308532784de4fb3ffed25458f.patch
> +  # https://github.com/open-mpi/ompi/commit/a3026c016a6a8be379f62585b6ddc070175c8106.patch
> +  patches = [
> +    ./ucx-1.8.patch

There should not be unnecessary patches. If it becomes relevant with the next release then it should be added. Consider also to use `fetchPatch` for patches that can be fetched online.
