From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Fri, 02 Dec 2016 17:36:26 +0000
Message-ID: <19529.rc90685196@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90369237@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90369237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90685196
X-GitHub-Login: ip1981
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

This suggests that you use local mysql only. If so, you don't need any passwords: use UNIX-socket authentication. But I think local mysql is not a strategy, and then the service better not to depends on mysql, or poll it.
