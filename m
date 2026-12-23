From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Wed, 23 Dec 2026 19:40:48 +0000
Message-ID: <605737.rc5037717069@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5018465206@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5018465206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5037717069
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223194048.Wkc3jNB6nwG9WFF9ghT8ZM1HZo7k8PMAm4f_jff6ua8@z>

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

I agree with @niklaskorz  about the use of "request changes", but I like @keenanweaver 's formatting style. Thanks to both!
