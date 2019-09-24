From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 24 Sep 2019 18:15:29 +0000
Message-ID: <53416.rc327763194@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc322038218@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc322038218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r327763194
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,565 @@
> [...]
> +    users.groups.funkwhale = {};
> +
> +    services.ntp.enable = true; 
> +    services.redis.enable =  true;
> +    services.postgresql = {
> +      enable = true;
> +      authentication = pkgs.lib.mkOverride 10 ''
> +        local all all trust

Sorry about that. fixed
