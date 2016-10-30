From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services: Add Interplanetary File System service
Date: Sun, 30 Oct 2016 20:59:23 +0000
Message-ID: <20004.rc85669187@nixpkgs.nixlore.dev>
In-Reply-To: <20004.patch.fc5cc8515e39@nixpkgs.nixlore.dev>
References: <20004@nixpkgs.nixlore.dev> <20004.patch.fc5cc8515e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20004#discussion_r85669187
X-GitHub-Login: Mic92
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

Could not `su` be used here?
