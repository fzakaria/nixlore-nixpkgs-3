From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 21:47:49 +0000
Message-ID: <19529.rc90544639@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90369237@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90369237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90544639
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,187 @@
> [...]
> +    }];
> +    users.extraGroups = [{
> +      name = "keystone";
> +    }];
> +
> +    systemd.services.keystone-all = {
> +        description = "OpenStack Keystone Daemon";
> +        after = [ "mysql.service" "network.target"];

Remember that if you use requires and mysql fail or restart this component will be failed as well, make sure that's what you expect :-)
