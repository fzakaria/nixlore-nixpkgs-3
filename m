From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Mon, 05 Dec 2016 08:20:08 +0000
Message-ID: <20905.rc90818125@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc90788234@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc90788234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90818125
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +  cfg = config.virtualisation.keystone;
> +  keystoneConf = pkgs.writeText "keystone.conf" ''
> +    [DEFAULT]
> +    admin_token = ${cfg.adminToken}
> +    policy_file=${cfg.package}/etc/policy.json
> +
> +    [database]
> +    connection = mysql://${cfg.database.user}:${cfg.database.password}@${cfg.database.host}/${cfg.database.name}

Done
