From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] SELinux libs and tools: 2.4 -> 2.7
Date: Tue, 20 Mar 2018 14:11:40 +0000
Message-ID: <36978.rc175778975@nixpkgs.nixlore.dev>
In-Reply-To: <36978.patch.07fe29741b0c@nixpkgs.nixlore.dev>
References: <36978@nixpkgs.nixlore.dev> <36978.patch.07fe29741b0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36978#discussion_r175778975
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/setools/default.nix b/pkgs/os-specific/linux/setools/default.nix
> @@ -1,35 +1,42 @@
> [...]
> -  NIX_CFLAGS_COMPILE = "-fstack-protector-all";
> -  NIX_LDFLAGS = "-L${libsepol}/lib -L${libselinux}/lib";
> +  setupPyBuildFlags = [ "-i" ];
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig python swig2 bison flex ];
> -  buildInputs = [ tcl libxml2 sqlite bzip2 ];
> +  preBuild = ''
> +    export SEPOL="${libsepol}/lib/libsepol.a"

Is `libsepol` supposed to be statically linked?
