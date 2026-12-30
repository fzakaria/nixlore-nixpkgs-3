From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scroll: init at 1.12.22
Date: Wed, 30 Dec 2026 20:12:05 +0000
Message-ID: <544657.rc5102578915@nixpkgs.nixlore.dev>
In-Reply-To: <544657.patch.5e74bf3cf04d@nixpkgs.nixlore.dev>
References: <544657@nixpkgs.nixlore.dev> <544657.patch.5e74bf3cf04d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544657#discussion_r5102578915
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230201205.kIt8NgCKm4eiC1d6YsW3-8W1Mbf1aZ331rvD1tn3CeA@z>

> diff --git a/pkgs/by-name/sc/scroll-unwrapped/package.nix b/pkgs/by-name/sc/scroll-unwrapped/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    ];
> +
> +    nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [
> +      glslang
> +      lcms
> +      hwdata
> +      libliftoff
> +    ];

You really need to redo this derivation properly. This just won't do. So, you need to identify all the dependencies that `scroll` requires as `nativeBuildInputs` and list them here. You don’t simply overwrite other derivations in order to create new ones.
