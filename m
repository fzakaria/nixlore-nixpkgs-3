From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Mon, 30 Jul 2018 22:40:19 +0000
Message-ID: <44134.rc206345086@nixpkgs.nixlore.dev>
In-Reply-To: <44134.rc205930588@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.rc205930588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r206345086
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,92 @@
> [...]
> +      type        = types.int;
> +      default     = 5201;
> +      description = "Server port to listen on for iperf3 client requsts";
> +    };
> +    affinity = mkOption {
> +      type        = types.nullOr types.string;
> +      default     = null;
> +      description = "CPU affinity for the process";

The `n,m` syntax is only valid for the client, so I guess this wouldn't make too much sense.
