From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add `stubby` DNS-over-TLS service module
Date: Mon, 09 Apr 2018 00:20:01 +0000
Message-ID: <38586.rc179967610@nixpkgs.nixlore.dev>
In-Reply-To: <38586.r110306302@nixpkgs.nixlore.dev>
References: <38586@nixpkgs.nixlore.dev> <38586.r110306302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38586#discussion_r179967610
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -0,0 +1,196 @@
> [...]
> +          Uses port 53 by default. 
> +          Ise IP@port to specify a different port.
> +        '';
> +      };
> +
> +      roundRobinUpstreams = mkOption {
> +        default = "1";
> +        type = types.str;

Should be `types.bool`, also for `subnetPrivate` (and update option descriptions accordingly)
