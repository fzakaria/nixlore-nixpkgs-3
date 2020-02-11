From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 14:26:43 +0000
Message-ID: <79771.rc377666279@nixpkgs.nixlore.dev>
In-Reply-To: <79771.rc377517033@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.rc377517033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377666279
X-GitHub-Login: ikervagyok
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

as a dependency, or the whole package?
