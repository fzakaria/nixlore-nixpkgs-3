From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 05 Jul 2019 00:27:53 +0000
Message-ID: <64319.rc300513047@nixpkgs.nixlore.dev>
In-Reply-To: <64319.r258186510@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.r258186510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r300513047
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/cling.nix b/pkgs/applications/science/misc/root/cling.nix
> @@ -0,0 +1,56 @@
> [...]
> +    cmake --build .
> +    cmake --build . --target install
> +  '';
> +
> +  installPhase = ''
> +    wrapProgram $out/bin/cling --add-flags "-idirafter ${glibc.dev}/include"
> +  '';
> +}

`meta` is missing. Please see [CONTRIBUTING.md > Submitting changes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes) for what information should be included.
