From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:46:09 +0000
Message-ID: <20905.rc90788584@nixpkgs.nixlore.dev>
In-Reply-To: <20905.r11303961@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.r11303961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788584
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +      uid = config.ids.uids.keystone;
> +    }];
> +    users.extraGroups = [{
> +      name = "keystone";
> +      gid = config.ids.gids.keystone;
> +    }];
> +
> +    systemd.services.keystone-all = {

why not just keystone?
