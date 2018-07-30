From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add new module for cfssl
Date: Mon, 30 Jul 2018 18:47:24 +0000
Message-ID: <44127.rc206281363@nixpkgs.nixlore.dev>
In-Reply-To: <44127.patch.7d7c36f8be6b@nixpkgs.nixlore.dev>
References: <44127@nixpkgs.nixlore.dev> <44127.patch.7d7c36f8be6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44127#discussion_r206281363
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
> @@ -0,0 +1,209 @@
> [...]
> +            (opt "ca" ca)
> +            (opt "ca-key" caKey)
> +            (opt "ca-bundle" caBundle)
> +            (opt "int-bundle" intBundle)
> +            (opt "int-dir" intDir)
> +            (opt "metadata" metadata)
> +            (opt "remote" remote)
> +            (opt "config" configFile)

I only just saw this, how does this config option interact with the other args? Because if it can provide all these values, then it would make sense to have a `configFile` option allowing you to pass your own config file (which would be passed via `--config` if it's set), and fall back to a generated config file from all the other options. Only the `--config` arg would need to be passed in both cases.

Edit: This also allows the user to not store secrets in the store, as they can provide their own config somewhere out of /nix/store.
