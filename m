From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxHeaders: 4.19.16 -> 5.5
Date: Sat, 01 Feb 2020 06:48:27 +0000
Message-ID: <78994.rc373762751@nixpkgs.nixlore.dev>
In-Reply-To: <78994.patch.330707e54dbc@nixpkgs.nixlore.dev>
References: <78994@nixpkgs.nixlore.dev> <78994.patch.330707e54dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78994#discussion_r373762751
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -16,7 +16,7 @@ let
>      # We do this so we have a build->build, not build->host, C compiler.
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>      # `elf-header` is null when libc provides `elf.h`.
> -    nativeBuildInputs = [ perl elf-header ];
> +    nativeBuildInputs = [ perl rsync elf-header ];

The new `make headers_install` installs the headers using rsync (to copy only `.h` files).
