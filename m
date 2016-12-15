From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Thu, 15 Dec 2016 12:11:16 +0000
Message-ID: <20905.rc92597444@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc92585916@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc92585916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r92597444
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack/keystone.nix b/nixos/modules/virtualisation/openstack/keystone.nix
> @@ -1,22 +1,25 @@
> [...]
> -    admin_token = ${cfg.adminToken}
> +    admin_token = ${cfg.adminToken.pattern}
>      policy_file=${cfg.package}/etc/policy.json
>  
>      [database]
> -    connection = ${cfg.databaseConnection}
> +
> +    connection = "mysql://${cfg.database.user}:${cfg.database.password.pattern}@${cfg.database.host}/${cfg.database.name}"

I didn't test it with another database, so I prefer to let it hardcoded for now. If another backend is required and tested, we could easily add it by preserving backward compatibility.
