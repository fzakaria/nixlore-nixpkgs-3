From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Tue, 24 Mar 2020 17:21:37 +0000
Message-ID: <82082.rc397329682@nixpkgs.nixlore.dev>
In-Reply-To: <82082.rc397315051@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev> <82082.rc397315051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#discussion_r397329682
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    export EXTRA_LDFLAGS="-L${linuxPackages.nvidia_x11}/lib"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin; cp katago $out/bin;
> +  '' + lib.optionalString cudaSupport ''
> +    wrapProgram $out/bin/katago \
> +      --prefix LD_LIBRARY_PATH : "${linuxPackages.nvidia_x11}/lib"

Good catch.  I pulled this from @grahamc 's Nix CUDA example github.  I'm pretty sure if you're using legacy drivers for nvidia you probably won't be able to run CUDA anyway (and/or running CUDA will have no advantages over plain OpenCL).

But for the beta version or a different kernel version, will the drivers in `/run/opengl-driver/lib` be sufficient?  I've tested it out on my computer and it works with the default versions on my computer.
