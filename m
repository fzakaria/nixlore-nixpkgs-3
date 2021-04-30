From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotier-one: service add
Date: Fri, 30 Apr 2021 17:10:38 +0000
Message-ID: <8639.rc624033638@nixpkgs.nixlore.dev>
In-Reply-To: <8639.patch.5297371b95ed@nixpkgs.nixlore.dev>
References: <8639@nixpkgs.nixlore.dev> <8639.patch.5297371b95ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8639#discussion_r624033638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -0,0 +1,32 @@
> [...]
> +      description = "ZeroTierOne";
> +      path = [ pkgs.zerotierone ];
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart =
> +        ''
> +        mkdir -p /var/lib/zerotier-one
> +        chmod 700 /var/lib/zerotier-one

Why not `-R`?
