From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 14:22:02 +0000
Message-ID: <605737.rc5018583974@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5018465206@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5018465206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5018583974
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142202.QLoChnl4GTO8n-q9p8mrsXES8Tjh9LPF8jRuv00Ha98@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  # Tests start servers on localhost
> +  __darwinAllowLocalNetworking = true;
> +
> +  passthru = {
> +    tests.nixos = nixosTests.tangled-knot;
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=v(\\d+\\.\\d+\\.\\d+)$" ];

It's a nit. Just suggesting uniformity with `cargoBuildFlags`
