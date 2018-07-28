From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Sat, 28 Jul 2018 02:49:09 +0000
Message-ID: <44134.rc205930470@nixpkgs.nixlore.dev>
In-Reply-To: <44134.r141305071@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.r141305071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r205930470
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,92 @@
> [...]
> +      type        = types.nullOr types.string;
> +      default     = null;
> +      description = "Path to the configuration file containing authorized users credentials to run iperf tests";
> +    };
> +    extraFlags = mkOption {
> +      type        = types.listOf types.string;
> +      default     = [ ];
> +      description = "Extra flags to pass to iperf3(1)";

All the descriptions should end with a colon.
