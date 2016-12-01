From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 21:34:40 +0000
Message-ID: <19529.rc90542308@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90369237@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90369237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90542308
X-GitHub-Login: nlewo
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

I added `requires` statement.
