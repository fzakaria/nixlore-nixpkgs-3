From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Wed, 20 Feb 2019 19:12:39 +0000
Message-ID: <55422.rc258634876@nixpkgs.nixlore.dev>
In-Reply-To: <55422.rc257520543@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.rc257520543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r258634876
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ethminer.nix b/nixos/modules/services/misc/ethminer.nix
> @@ -0,0 +1,136 @@
> [...]
> +        type = types.int;
> +        default = 1000;
> +        description = "time to recheck.";
> +      };
> +
> +      toolkit = mkOption {
> +        type = types.string;
> +        default = "cuda";

```
type = types.enum [ "cuda" "opencl" ];
```
(untested)
