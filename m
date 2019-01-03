From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Thu, 03 Jan 2019 20:22:43 +0000
Message-ID: <53300.rc245122086@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc245078055@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc245078055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r245122086
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/mod.nix b/pkgs/games/openra/mod.nix
> @@ -0,0 +1,86 @@
> [...]
> +    mod.src
> +    engine.src
> +  ];
> +
> +  sourceRoot = ".";
> +
> +  postUnpack = ''
> +    mv ${engine.src.name} ${mod.src.name}

I asked this too, but my own attempts failed. From what I understand the mods need to have the source of the engine available, and since every mod uses a specific engine so far, there is also not much gained with separately building the engine anyway.
