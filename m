From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Mon, 05 Dec 2016 08:24:12 +0000
Message-ID: <20905.rc90818537@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc90788776@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc90788776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90818537
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +        preStart = ''
> +          mkdir -m 755 -p /var/lib/keystone
> +          # Initialise the database
> +          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} db_sync
> +          # Set up the keystone's PKI infrastructure
> +          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} pki_setup --keystone-user keystone --keystone-group keystone
> +        '';
> +	postStart = optionalString cfg.bootstrap.enable ''

Done
