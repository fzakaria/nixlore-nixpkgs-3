From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Wed, 12 Feb 2020 08:36:33 +0000
Message-ID: <79771.rc378103551@nixpkgs.nixlore.dev>
In-Reply-To: <79771.rc377517033@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.rc377517033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r378103551
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -40,21 +52,28 @@ in stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [ perl ];
>  
> -  configureFlags = with stdenv; lib.optional (!cudaSupport) "--disable-mca-dso"
> +  configureFlags = with stdenv; [
> +    "--with-cma"
> +    "--with-hwloc=${hwloc.dev}"
> +    "--with-ofi=${libfabric}"

I would leave the whole package out for now since the `libfabric`  is not even built with OmniPath in the present version. We can add that later, when it becomes relevant.
