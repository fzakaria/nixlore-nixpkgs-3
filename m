From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lumpy, sambamba, and samblaster
Date: Tue, 25 Feb 2020 06:22:35 +0000
Message-ID: <75843.rc383679047@nixpkgs.nixlore.dev>
In-Reply-To: <75843.patch.617483d27a35@nixpkgs.nixlore.dev>
References: <75843@nixpkgs.nixlore.dev> <75843.patch.617483d27a35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75843#discussion_r383679047
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/sambamba/default.nix b/pkgs/applications/science/biology/sambamba/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ which python3 dmd ldc ];
> +  buildInputs = [ zlib ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp bin/sambamba-${version} $out/bin/sambamba

In comparison, this project has an `install` target: https://github.com/biod/sambamba/blob/a4b00af81f95956ff8a31b3c60510aaee5d1ed32/Makefile#L114
