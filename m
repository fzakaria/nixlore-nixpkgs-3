From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Tue, 24 Mar 2020 17:00:44 +0000
Message-ID: <82082.rc397315051@nixpkgs.nixlore.dev>
In-Reply-To: <82082.patch.dc3a76ae0ae6@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev> <82082.patch.dc3a76ae0ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#discussion_r397315051
X-GitHub-Login: averelld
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

I'm not sure about this and `EXTRA_LDFLAGS` above, because it directly references a specific build, but maybe someone is using nvidiaBeta/Legacy or a different kernel version, and these libraries won't work. In that case, this should rather be `/run/opengl-driver/lib`.
