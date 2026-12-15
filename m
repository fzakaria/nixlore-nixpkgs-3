From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] bun: build from source
Date: Tue, 15 Dec 2026 18:06:58 +0000
Message-ID: <555390.rc4934330420@nixpkgs.nixlore.dev>
In-Reply-To: <555390.patch.42ea5a48b6e2@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev> <555390.patch.42ea5a48b6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#discussion_r4934330420
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215180658.sgSfZaPxpH4v1nroV-HtBeictbvR1ZRkPnxtu4r9Cng@z>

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

Why are we not using a tag here?
