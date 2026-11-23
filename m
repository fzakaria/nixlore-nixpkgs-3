From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Mon, 23 Nov 2026 15:19:42 +0000
Message-ID: <587941.rc4667804650@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4667804650
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123151942.TCA_hGTJxD9QMjMYzsF2dhTYSdR1wKz1H_tXHcIf604@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MikeQu223";
> +    repo = "Rhine-Music-Database";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-f3Bjojbyb7lupOwG7VrtnnRHudYBlrBnFc6wVuHpLgY=";
> +  };
> +
> +  nodejs = nodejs_26;

Let's drop this once switching to the default `nodejs`, as `buildNpmPackage` passes it automatically.
