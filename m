From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 0.6.5 -> 0.7.2 with service
Date: Fri, 26 May 2017 20:19:04 +0000
Message-ID: <26130.rc118782293@nixpkgs.nixlore.dev>
In-Reply-To: <26130.patch.3f693e5f9be4@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev> <26130.patch.3f693e5f9be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130#discussion_r118782293
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -0,0 +1,196 @@
> [...]
> +          default = "127.0.0.1:8200";
> +          description = ''
> +            The name of the ip interface to listen to.
> +          '';
> +        };
> +
> +        cluster_address = mkOption {
> +          type = types.str;

Rather than using `""` to denote an unset `cluster_address`, I'd recommend making this `types.nullOr types.str`, with `default = null`.
