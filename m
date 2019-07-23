From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Tue, 23 Jul 2019 11:33:44 +0000
Message-ID: <61438.rc306268760@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304327812@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304327812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r306268760
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  ];
> +
> +  configurePhase = ''
> +     patchShebangs ./configure.py
> +    ./configure.py --mode=release
> +  '';
> +  buildPhase = ''
> +    ninja -j "$NIX_BUILD_CORES" -v

You are absolutely Sir, it does work out of the box! Removed the `buildPhase` override entirely.
