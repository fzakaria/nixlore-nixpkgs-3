From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Mon, 30 Jul 2018 22:58:33 +0000
Message-ID: <43089.rc206348675@nixpkgs.nixlore.dev>
In-Reply-To: <43089.rc206288156@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.rc206288156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r206348675
X-GitHub-Login: elitak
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

If some process has an open handle in there, I don't want that to prevent a remount. This is a FUSE virtual FS, anyway, so I can't imagine how any harm could result from this.
