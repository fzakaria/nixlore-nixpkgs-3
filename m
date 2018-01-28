From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpupower, pciutils: enable cross compiling
Date: Sun, 28 Jan 2018 03:04:38 +0000
Message-ID: <34312.rc164287558@nixpkgs.nixlore.dev>
In-Reply-To: <34312.patch.84f54b898aaf@nixpkgs.nixlore.dev>
References: <34312@nixpkgs.nixlore.dev> <34312.patch.84f54b898aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34312#discussion_r164287558
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpupower/default.nix b/pkgs/os-specific/linux/cpupower/default.nix
> @@ -1,22 +1,21 @@
> [...]
>  
>  stdenv.mkDerivation {
>    name = "cpupower-${kernel.version}";
>  
>    src = kernel.src;
>  
> -  buildInputs = [ coreutils pciutils gettext ];
> +  nativeBuildInputs = [ buildPackages.gettext ];

Drop `buildPackages.` here, just `gettext`.
