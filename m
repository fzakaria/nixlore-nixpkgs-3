From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Mon, 13 Aug 2018 18:00:10 +0000
Message-ID: <44134.rc209702785@nixpkgs.nixlore.dev>
In-Reply-To: <44134.r145768010@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.r145768010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r209702785
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,87 @@
> [...]
> +    };
> +    debug = mkOption {
> +      type        = types.bool;
> +      default     = false;
> +      description = "Emit debugging output.";
> +    };
> +    rsaPrivateKey = mkOption {
> +      type        = types.nullOr types.str;

`types.str` -> `types.path`
