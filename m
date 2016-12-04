From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:34:40 +0000
Message-ID: <20905.rc90788234@nixpkgs.nixlore.dev>
In-Reply-To: <20905.r11303961@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.r11303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788234
X-GitHub-Login: spinus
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

I'm not sure, but maybe would be better to move all this config line as parameter instead of splitting it into smaller parts? For example keystone supports postgresql as well, in such a case user could just paste all the connection string.

In the description field there could be a link to keystone documentation. there is also example field in mkOption so you could provide one or two examples.

And probably this could be a "secret".
