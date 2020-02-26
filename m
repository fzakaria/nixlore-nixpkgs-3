From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lumpy, sambamba, and samblaster
Date: Wed, 26 Feb 2020 08:46:25 +0000
Message-ID: <75843.rc384343944@nixpkgs.nixlore.dev>
In-Reply-To: <75843.rc383679047@nixpkgs.nixlore.dev>
References: <75843@nixpkgs.nixlore.dev> <75843.rc383679047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75843#discussion_r384343944
X-GitHub-Login: jbedo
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

The install target is broken because it builds the binary under a different name. I have added a comment reflecting this.
