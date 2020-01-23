From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge pull request #78358 from serokell/yorickvp/alertmanager-secret
Date: Thu, 23 Jan 2020 22:16:10 +0000
Message-ID: <78358.rc370384246@nixpkgs.nixlore.dev>
In-Reply-To: <78358.patch.ed6e4a936c11@nixpkgs.nixlore.dev>
References: <78358@nixpkgs.nixlore.dev> <78358.patch.ed6e4a936c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78358#discussion_r370384246
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -127,6 +127,16 @@ in {
> [...]
> +
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/root/alertmanager.env";
> +        description = ''
> +          File to load as environment file. Useful to insert secrets
> +          into the configuration (via envsubst).

Ah wait, can you add some text here explaining how the substitution works?
