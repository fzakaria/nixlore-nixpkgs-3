From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init at liberty version
Date: Thu, 29 Dec 2016 17:52:20 +0000
Message-ID: <21447.rc94161717@nixpkgs.nixlore.dev>
In-Reply-To: <21447.rc94142598@nixpkgs.nixlore.dev>
References: <21447@nixpkgs.nixlore.dev> <21447.rc94142598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21447#discussion_r94161717
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack/glance.nix b/nixos/modules/virtualisation/openstack/glance.nix
> @@ -0,0 +1,249 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    # Note: when changing the default, make it conditional on
> +    # ‘system.stateVersion’ to maintain compatibility with existing
> +    # systems!
> +    virtualisation.openstack.glance.package = mkDefault pkgs.glance;

Default packages used to break manual, but that can be mitigated now with `defaultText` so we can change this.
