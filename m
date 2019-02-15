From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 18:54:50 +0000
Message-ID: <51733.rc257351044@nixpkgs.nixlore.dev>
In-Reply-To: <51733.rc257104704@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.rc257104704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257351044
X-GitHub-Login: averelld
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

Those are binaries that are mounted into the container (and therefore patched to work inside), but that probably doesn't make sense for naming the source, so it's just /bin now.
