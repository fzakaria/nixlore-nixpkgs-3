From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Mon, 30 Jul 2018 19:10:07 +0000
Message-ID: <43089.rc206288156@nixpkgs.nixlore.dev>
In-Reply-To: <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r206288156
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -233,15 +254,24 @@ in {
> [...]
>        preStart = ''
> -        install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.dataDir}
> +        install -m 0755 -o "${cfg.user}" -g "${cfg.group}" -d "${cfg.dataDir}"
>        '' + optionalString cfg.autoMount ''
> -        install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.ipfsMountDir}
> -        install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.ipnsMountDir}
> +        # XXX Sometimes, the daemon stops or crashes without unmounting.
> +        umount -l "${cfg.ipfsMountDir}" || true

Why a lazy unmount?
