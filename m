From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Fri, 15 Feb 2019 04:55:08 +0000
Message-ID: <51733.rc257104444@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r257104444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    mkdir -p deps/src/nvidia-modprobe-396.51
> +    tar -C deps/src/nvidia-modprobe-396.51 --strip-components=1 -xz \
> +      -f  ${nvidia-modprobe} nvidia-modprobe-396.51/modprobe-utils
> +    touch deps/src/nvidia-modprobe-396.51/.download_stamp
> +
> +    # Replace searching PATH for nvidia-smi etc. with output/mnt copies
> +    substituteInPlace src/nvc_info.c --replace "@out@" $out

Use `--subst-var-by out $out`
