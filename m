From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] misc minor cross fixups from @bgamari
Date: Tue, 23 Jan 2018 00:56:28 +0000
Message-ID: <34173.rc163116971@nixpkgs.nixlore.dev>
In-Reply-To: <34173.r90678787@nixpkgs.nixlore.dev>
References: <34173@nixpkgs.nixlore.dev> <34173.r90678787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34173#discussion_r163116971
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ zlib kmod which ];
>  
> -  makeFlags = "SHARED=yes PREFIX=\${out}";
> +  # We'll strip the binaries ourselves if we want to
> +  postPatch = '' substituteInPlace Makefile --replace 'STRIP=-s' "STRIP=" '';
> +
> +  # The build system is missing a -lz by default
> +  makeFlags = "SHARED=yes PREFIX=\${out} CC=${stdenv.cc.targetPrefix}gcc";

I don't think this worked before either? Let's use `makeFlagsArray` and `CC=$CC`.
