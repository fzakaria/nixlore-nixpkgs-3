From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: init at 1.3.5
Date: Tue, 24 Mar 2020 17:29:51 +0000
Message-ID: <82082.rc397335281@nixpkgs.nixlore.dev>
In-Reply-To: <82082.rc397315051@nixpkgs.nixlore.dev>
References: <82082@nixpkgs.nixlore.dev> <82082.rc397315051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82082#discussion_r397335281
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

I don't know, I'm also on default. Also the package won't get rebuilt if the drivers are upgraded, so I'm not sure. Maybe this is the recommended way.
