From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Wed, 15 Aug 2018 10:40:17 +0000
Message-ID: <45057.rc210230868@nixpkgs.nixlore.dev>
In-Reply-To: <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210230868
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      (fetchurl {
> +        url = "http://www.emhsoft.com/singularity/endgame-singularity-music-007.zip";
> +        sha256 = "0vf2qaf66jh56728pq1zbnw50yckjz6pf6c6qw6dl7vk60kkqnpb";
> +      })
> +    ];
> +  sourceRoot = ".";
> +
> +  buildInputs = [ unzip ]; # The music is zipped

This should be `nativeBuildInputs`. The difference is that `nativeBuildInputs` are used exclusively at build time. That is important for cross-compilation.

Similar to above comment, my style preference is one line per item for most lists. It makes for cleaner diffs when dependencies change and easier reordering.
