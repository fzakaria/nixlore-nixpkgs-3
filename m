From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Sun, 20 Dec 2026 11:46:46 +0000
Message-ID: <555390.rc4992788415@nixpkgs.nixlore.dev>
In-Reply-To: <555390.rc4934330420@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.rc4934330420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4992788415
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220114646.DeJjycRRW_s4GJjTmSRGnKE6Zl8KGKL_g1HyjoHybgk@z>

> diff --git a/pkgs/by-name/bu/bun-unwrapped/package.nix b/pkgs/by-name/bu/bun-unwrapped/package.nix
> @@ -0,0 +1,489 @@
> [...]
> +  nodeModulesHash =
> +    nodeModulesHashes.${buildPlatform.system}
> +      or (throw "Unsupported Bun node_modules platform: ${buildPlatform.system}");
> +
> +  src = fetchFromGitHub {
> +    owner = "oven-sh";
> +    repo = "bun";
> +    rev = revision;

We should use a tag here, we didnt use it at first so `bun --revision` would work properly
