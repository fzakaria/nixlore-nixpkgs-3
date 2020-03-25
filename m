From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Wed, 25 Mar 2020 02:54:07 +0000
Message-ID: <82082.rc397581233@nixpkgs.nixlore.dev>
In-Reply-To: <82082.rc397315051@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev> <82082.rc397315051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#discussion_r397581233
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

I had a talk with Clever on IRC about it, and he agreed that it should be `/run/opengl-driver/lib`; moreover, the rest of the packages in nixpkgs seem to also follow this format.
