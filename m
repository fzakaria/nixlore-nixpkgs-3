From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Fri, 12 Jun 2020 19:06:12 +0000
Message-ID: <43089.rc439596009@nixpkgs.nixlore.dev>
In-Reply-To: <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r439596009
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -22,35 +27,45 @@ let
> [...]
> +      ipfs repo fsck # last run of daemon may have left behind /api and /repo.lock, so clear them
>      '' + optionalString cfg.autoMount ''
> +      # XXX Sometimes, the daemon stops or crashes without unmounting.
> +      umount -l "${cfg.ipfsMountDir}" || true
> +      umount -l "${cfg.ipnsMountDir}" || true
> +      install -m 0755 -o "${cfg.user}" -g "${cfg.group}" -d "${cfg.ipfsMountDir}"
> +      install -m 0755 -o "${cfg.user}" -g "${cfg.group}" -d "${cfg.ipnsMountDir}"
> +>>>>>>> 03a4ab9399b... ipfs: initialConfig option + fixes

merge artifact
