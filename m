From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] HPC improvements
Date: Tue, 11 Feb 2020 09:33:44 +0000
Message-ID: <79771.rc377521900@nixpkgs.nixlore.dev>
In-Reply-To: <79771.patch.11f5ef585cae@nixpkgs.nixlore.dev>
References: <79771@nixpkgs.nixlore.dev> <79771.patch.11f5ef585cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79771#discussion_r377521900
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -40,21 +52,28 @@ in stdenv.mkDerivation rec {
> [...]
> +  configureFlags = with stdenv; [
> +    "--with-cma"
> +    "--with-hwloc=${hwloc.dev}"
> +    "--with-ofi=${libfabric}"
> +    "--with-pmi=${pmix}"
> +    "--with-pmix=${pmix} --enable-install-libpmix"
> +    "--with-verbs=${rdma-core}"
> +    "--with-ucx=${ucx}"

We (@mekeetsa) are testing UCX with infiniband at the moment (see also https://github.com/markuskowa/NixOS-QChem/blob/ucx/ucx/default.nix). Did you test it with an Infiniband configuration?
