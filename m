From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add services for Bitcoin, Dash, Parity and Monero
Date: Sun, 02 Apr 2017 22:00:33 +0000
Message-ID: <24576.rc109321396@nixpkgs.nixlore.dev>
In-Reply-To: <24576.patch.a4286743a2af@nixpkgs.nixlore.dev>
References: <24576@nixpkgs.nixlore.dev> <24576.patch.a4286743a2af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24576#discussion_r109321396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/parity.nix b/nixos/modules/services/blockchain/parity.nix
> @@ -0,0 +1,103 @@
> [...]
> +      extraUsers = optionalAttrs (cfg.user == opts.user.default) (singleton {
> +        name = opts.user.default;
> +        uid = config.ids.uids.${opts.user.default};
> +        group = opts.group.default;
> +        description = opts.user.description;
> +        home = cfg.dataDir;
> +        createHome = true;
> +      });

Does this really requires a home in "/home"? Usually system user a created in /var/lib/<service>. This directory can be created on service start.
