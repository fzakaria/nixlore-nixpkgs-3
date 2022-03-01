From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Tue, 01 Mar 2022 20:02:09 +0000
Message-ID: <48762.rc817099441@nixpkgs.nixlore.dev>
In-Reply-To: <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.patch.8fde142acdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r817099441
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,451 @@
> [...]
> +  libDir = "/var/lib/burp";
> +
> +  cfg = config.services.burp;
> +  burp_conf = pkgs.writeText "burp.conf" ''
> +    mode = client
> +    pidfile = /run/burp/burp.pid
> +
> +    port = ${toString cfg.client.port}

Already mentioned this in https://github.com/NixOS/nixpkgs/pull/48762#issuecomment-513591625, but by now we should really be using the approach from NixOS/rfcs#42 for this, see also https://github.com/NixOS/nixpkgs/issues/144575. By now there are a lot of NixOS modules which make use of that approach which you can use for reference. Grep for `freeformType` in nixpkgs to see them. You can also check out [the documentation](https://nixos.org/manual/nixos/stable/index.html#sec-freeform-modules).
