From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Wed, 24 Apr 2019 15:35:44 +0000
Message-ID: <53043.rc278188880@nixpkgs.nixlore.dev>
In-Reply-To: <53043.patch.abf60791e2bd@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev> <53043.patch.abf60791e2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#discussion_r278188880
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -0,0 +1,312 @@
> [...]
> +        default = null;
> +        type = with types; nullOr str;
> +        description = ''
> +          The kernel routing table to add this interface's
> +          associated routes to. Setting this is useful for e.g. policy routing
> +          ("ip rule") or virtual routing and forwarding ("ip vrf"). Both numeric
> +          table IDs and table names (/etc/rt_tables) can be used. Defaults to
> +          "main".

Should the default be declared in the option's `default` instead?
