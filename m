From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Sat, 28 Jul 2018 02:43:42 +0000
Message-ID: <44134.rc205930356@nixpkgs.nixlore.dev>
In-Reply-To: <44134.r141305071@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.r141305071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r205930356
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,92 @@
> [...]
> +    };
> +    authorizedUsersFile = mkOption {
> +      type        = types.nullOr types.string;
> +      default     = null;
> +      description = "Path to the configuration file containing authorized users credentials to run iperf tests";
> +    };
> +    extraFlags = mkOption {
> +      type        = types.listOf types.string;

Use `types.str` instead of `types.string` in all of the options.
