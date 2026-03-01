From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Sun, 01 Mar 2026 01:07:12 +0000
Message-ID: <490242.rc2868101356@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#discussion_r2868101356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260301010712.GQbgWT47m3o6Jg3unhUgz3bkXKxy_zpnk2_dNHit4bQ@z>

> diff --git a/pkgs/by-name/to/torch-mlir/package.nix b/pkgs/by-name/to/torch-mlir/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    libxml2
> +    ncurses
> +  ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    cmake -G Ninja \

Please use the standard cmake configure phase and configureFlags (IIRC)
