From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Fri, 30 Nov 2018 18:21:40 +0000
Message-ID: <38665.rc237955255@nixpkgs.nixlore.dev>
In-Reply-To: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r237955255
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,170 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "
> +          Whether to enable the CockroachDB server.
> +        ";
> +      };
> +
> +      package = mkOption {

Do we really need a package option here, honestly? Realistically, CockroachDB doesn't support multiple versions in an LTS manner like MySQL or PostgreSQL. They probably *will* in the future but I think that's a bridge we can cross later on. What this means is that every time there's an upgrade, we're probably going to just move to it directly, for security/bugfixes that won't exist in prior versions, for example, as I recently did in c90a45a3832ac4ea7f265016710f19522df1b109. Unless we start packaging multiple versions, there's no easy way to even create a new expression without just overriding it in your `configuration.nix` or writing/copy pasting your own.
