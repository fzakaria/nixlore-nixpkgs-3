From: "zokrezyl" <zokrezyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zmalllinugz: init at 5.3.8 (linux kernel version)
Date: Sun, 03 Nov 2019 15:29:25 +0000
Message-ID: <72714.rc341857392@nixpkgs.nixlore.dev>
In-Reply-To: <72714.rc341856178@nixpkgs.nixlore.dev>
References: <72714@nixpkgs.nixlore.dev> <72714.rc341856178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72714#discussion_r341857392
X-GitHub-Login: zokrezyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zmalllinugz/default.nix b/pkgs/os-specific/linux/zmalllinugz/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    zmalllinugz_config=''${array[1]}
> +    tar -xf $kernel_tar_gz
> +    sourceRoot=linux-${version}
> +    cp $zmalllinugz_config $sourceRoot/.config
> +
> +  '';
> +  buildPhase = ''
> +    make -j $NIX_BUILD_CORES all

ok, fixed, new commit coming
