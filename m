From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services: Add Interplanetary File System service
Date: Mon, 31 Oct 2016 15:52:42 +0000
Message-ID: <20004.rc85768796@nixpkgs.nixlore.dev>
In-Reply-To: <20004.rc85669187@nixpkgs.nixlore.dev>
References: <20004@nixpkgs.nixlore.dev> <20004.rc85669187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20004#discussion_r85768796
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +      preStart =
> +        ''
> +          mkdir -m 0755 -p ${cfg.dataDir}
> +          chown ${cfg.user}:${cfg.group} ${cfg.dataDir}
> +          if [[ ! -d ${cfg.dataDir}/.ipfs ]]; then
> +            cd ${cfg.dataDir}
> +            ${pkgs.runit}/bin/chpst -u "${cfg.user}:${cfg.group}" ipfs init

Sure. Changed it accordingly. runit's `chpst` is just a nice alternative if the user does not have a login shell since you need to provide that with `su`.
