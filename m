From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-docker module/package
Date: Thu, 21 Feb 2019 17:14:23 +0000
Message-ID: <51733.rc259028647@nixpkgs.nixlore.dev>
In-Reply-To: <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
References: <51733@nixpkgs.nixlore.dev> <51733.patch.d6c2fe76ed75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51733#discussion_r259028647
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/libnvc.nix b/pkgs/applications/virtualization/nvidia-docker/libnvc.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p deps/src/nvidia-modprobe-396.51
> +    tar -C deps/src/nvidia-modprobe-396.51 --strip-components=1 -xz \
> +      -f  ${nvidia-modprobe} nvidia-modprobe-396.51/modprobe-utils
> +    touch deps/src/nvidia-modprobe-396.51/.download_stamp
> +  '';
> +
> +  buildInputs = [ libelf libcap libseccomp ];
> +}

`meta` for this package is missing.
