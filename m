From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Sun, 28 Jan 2018 22:39:45 +0000
Message-ID: <34312.rc164315038@nixpkgs.nixlore.dev>
In-Reply-To: <34312.rc164287576@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev> <34312.rc164287576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#discussion_r164315038
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
> @@ -1,22 +1,21 @@
> [...]
>  stdenv.mkDerivation {
>    name = "cpupower-${kernel.version}";
>  
>    src = kernel.src;
>  
> -  buildInputs = [ coreutils pciutils gettext ];
> +  nativeBuildInputs = [ buildPackages.gettext ];
> +  buildInputs = [ coreutils pciutils ];

It's also part of `stdenv`.
