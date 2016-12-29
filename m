From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init at liberty version
Date: Thu, 29 Dec 2016 17:46:01 +0000
Message-ID: <21447.rc94161167@nixpkgs.nixlore.dev>
In-Reply-To: <21447.rc94142598@nixpkgs.nixlore.dev>
References: <21447@nixpkgs.nixlore.dev> <21447.rc94142598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21447#discussion_r94161167
X-GitHub-Login: nlewo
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

In fact, I don't understand why it is implemented like this (this is inhertited from @domenkozar works), it's why I let it like this...
