From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdma-core: fix rxe_cfg and platforms flags
Date: Tue, 30 Jan 2018 23:12:25 +0000
Message-ID: <34407.rc164908660@nixpkgs.nixlore.dev>
In-Reply-To: <34407.rc164683388@nixpkgs.nixlore.dev>
References: <34407@nixpkgs.nixlore.dev> <34407.rc164683388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34407#discussion_r164908660
X-GitHub-Login: markuskowa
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

Yes it does make sense. /var/lib is a good choice. Just checked your commit, it works. Thanks!
