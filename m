From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 04:52:03 +0000
Message-ID: <51733.rc257104095@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257104095
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,55 @@
> [...]
> +    # Replace searching PATH for nvidia-smi etc. with output/mnt copies
> +    substituteInPlace src/nvc_info.c --replace "@out@" $out
> +  '';
> +
> +  buildInputs = [ libelf libcap libseccomp linuxPackages.nvidia_x11 ];
> +
> +  preInstall = ''
> +    install -Dm755 -t $out/mnt ${linuxPackages.nvidia_x11.bin}/bin/* ${persistenced}/bin/*

Use `lib.getBin linuxPackages.nvidia_x11` instead.
