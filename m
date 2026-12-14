From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strata-cli: init at 0.2.31
Date: Mon, 14 Dec 2026 16:39:22 +0000
Message-ID: <602326.rc4916528077@nixpkgs.nixlore.dev>
In-Reply-To: <602326.patch.3df98eb57ceb@nixpkgs.nixlore.dev>
References: <602326@nixpkgs.nixlore.dev> <602326.patch.3df98eb57ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602326#discussion_r4916528077
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214163922.7FZADc46B53tmeGbwlkhmW-fKZt3n_7k7aKujM3recM@z>

> diff --git a/pkgs/by-name/st/strata-cli/package.nix b/pkgs/by-name/st/strata-cli/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    "strata_cli"
> +    "strata_cli.cli"
> +    "strata_cli.launch.app"
> +    "strata_control"
> +    "serve.server"
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];

In python packages, the `checkPhase` and `installCheckPhase` phases are mapped together, so put everything in `nativeCheckInputs`.
