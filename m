From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:50:13 +0000
Message-ID: <20905.rc90788683@nixpkgs.nixlore.dev>
In-Reply-To: <20905.r11303961@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.r11303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788683
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} db_sync
> +          # Set up the keystone's PKI infrastructure
> +          ${cfg.package}/bin/keystone-manage --config-file=${keystoneConf} pki_setup --keystone-user keystone --keystone-group keystone
> +        '';
> +	postStart = optionalString cfg.bootstrap.enable ''
> +	    # Wait until the keystone is available for use
> +            count=0
> +            while ! curl -s  http://localhost:35357/v2.0 > /dev/null

Probably the port could be configurable (actually I'm not sure actually if it is related to endpointPublic or not). There was no other parameter to specify listening address.
