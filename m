From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Mon, 13 Aug 2018 18:02:06 +0000
Message-ID: <44134.rc209703378@nixpkgs.nixlore.dev>
In-Reply-To: <44134.r145768010@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.r145768010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r209703378
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,87 @@
> [...]
> +    enable = mkEnableOption "iperf3 network throughput testing server";
> +    port = mkOption {
> +      type        = types.ints.u16;
> +      default     = 5201;
> +      description = "Server port to listen on for iperf3 client requsts.";
> +    };
> +    affinity = mkOption {
> +      type        = types.nullOr types.str;

Ah, so yeah the `n/m` syntax doesn't make sense for the server, so only the `n` syntax does, which means the only valid values are integers, so I think this option should be adjusted to reflect that (and make the correct conversion with `toString` in the exec script).
