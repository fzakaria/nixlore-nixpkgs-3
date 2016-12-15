From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Thu, 15 Dec 2016 10:51:55 +0000
Message-ID: <20905.rc92585916@nixpkgs.nixlore.dev>
In-Reply-To: <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r92585916
X-GitHub-Login: Mic92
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

is hard coding `mysql://` wanted here?
