From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init at liberty version
Date: Sat, 31 Dec 2016 08:36:20 +0000
Message-ID: <21447.rc94270912@nixpkgs.nixlore.dev>
In-Reply-To: <21447.rc94142598@nixpkgs.nixlore.dev>
References: <21447@nixpkgs.nixlore.dev> <21447.rc94142598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21447#discussion_r94270912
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

@domenkozar thanks for your help but maybe i didn't understand your answer or it has been fixed... because in my last commit, I set the default package and in the manual the default package text is ` (build of glance-11.0.0) ` which seems to be clean and explicit.
