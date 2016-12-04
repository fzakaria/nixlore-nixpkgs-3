From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:45:41 +0000
Message-ID: <20905.rc90788567@nixpkgs.nixlore.dev>
In-Reply-To: <20905.r11303961@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.r11303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788567
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    # Note: when changing the default, make it conditional on
> +    # ‘system.stateVersion’ to maintain compatibility with existing
> +    # systems!
> +    virtualisation.keystone.package = mkDefault pkgs.keystone;
> +
> +    services.mysql.enable = mkDefault (cfg.database.host == "localhost");

Please don't :-)
This can be done on higher level. This can be surprise (also it was not mentioned in the description), maybe somebody would like to use postgres.
