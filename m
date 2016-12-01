From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Openstack modules
Date: Thu, 01 Dec 2016 21:37:40 +0000
Message-ID: <19529.rc90542801@nixpkgs.nixlore.dev>
In-Reply-To: <19529.rc90370688@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev> <19529.rc90370688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529#discussion_r90542801
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/neutron.nix b/nixos/modules/virtualisation/neutron.nix
> @@ -0,0 +1,369 @@
> [...]
> +	export OS_AUTH_URL=http://localhost:5000/v2.0
> +	export OS_USERNAME=${cfg.keystoneAdminUsername}
> +	export OS_PASSWORD=${cfg.keystoneAdminPassword}
> +	export OS_TENANT_NAME=${cfg.keystoneAdminTenant}
> +
> +        # Wait until the keystone is available for use
> +        count=0
> +        while ! keystone user-get ${cfg.keystoneAdminUsername} > /dev/null

I prefer to let it as it is since this is not really a timeout. We try 30 times but each try can be longer than 1 seconds.
