From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Wed, 13 Jun 2018 09:19:15 +0000
Message-ID: <40399.rc195011465@nixpkgs.nixlore.dev>
In-Reply-To: <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev> <40399.patch.5b748bd8fa51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#discussion_r195011465
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
> @@ -0,0 +1,205 @@
> [...]
> +        Which DataDog v6 agent package to use.
> +        Override the <literal>pythonPackages</literal> argument
> +        of this derivation to include more checks.
> +      '';
> +      type = types.package;
> +    };
> +
> +    apiKeyFile = mkOption {

API-wise we'd prefer if it was up to the user to determine whether they're fine with writing the key into a store path file or not. Moving config over from V5 is easily fixed with `builtins.toFile` but I thought I'd point it out anyways
