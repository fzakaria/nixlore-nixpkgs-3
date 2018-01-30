From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdma-core: fix rxe_cfg and platforms flags
Date: Tue, 30 Jan 2018 22:40:20 +0000
Message-ID: <34407.rc164901830@nixpkgs.nixlore.dev>
In-Reply-To: <34407.rc164683388@nixpkgs.nixlore.dev>
References: <34407@nixpkgs.nixlore.dev> <34407.rc164683388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34407#discussion_r164901830
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rdma-core/default.nix b/pkgs/os-specific/linux/rdma-core/default.nix
> @@ -16,16 +16,20 @@ in stdenv.mkDerivation {
> [...]
> -  buildInputs = [ libnl ethtool libudev python perl ];
> +  buildInputs = [ libnl ethtool nettools libudev python perl ];
>  
> -  postFixup = ''
> -    substituteInPlace $out/bin/rxe_cfg --replace ethtool "${ethtool}/bin/ethtool"
> +  postPatch = ''
> +    substituteInPlace providers/rxe/rxe_cfg.in \
> +      --replace '@CMAKE_INSTALL_FULL_SHAREDSTATEDIR@' '/run' \

This is strange, when looking at this code: https://github.com/linux-rdma/rdma-core/blob/master/CMakeLists.txt#L93

overriding `CMAKE_INSTALL_RUNDIR` with an absolute path as part of cmake flags should just work.
