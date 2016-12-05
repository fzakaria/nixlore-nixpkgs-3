From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Mon, 05 Dec 2016 08:23:39 +0000
Message-ID: <20905.rc90818478@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc90788584@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc90788584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90818478
X-GitHub-Login: nlewo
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

The binary name is keystone-all while the binary keystone is the client. For me, it's more clear to use keystone-all since I know this is the keystone server. This is a respond to the "why" and not a respond at the question "what is the best" ;)
