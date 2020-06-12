From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs: initialConfig option + fixes
Date: Fri, 12 Jun 2020 22:13:44 +0000
Message-ID: <43089.rc439662719@nixpkgs.nixlore.dev>
In-Reply-To: <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
References: <43089@nixpkgs.nixlore.dev> <43089.patch.1eba27ed0afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43089#discussion_r439662719
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -22,33 +27,43 @@ let
> [...]
>    };
>  
>    baseService = recursiveUpdate commonEnv {
>      wants = [ "ipfs-init.service" ];
>      # NB: migration must be performed prior to pre-start, else we get the failure message!
> -    preStart = optionalString cfg.autoMount ''
> +    preStart = ''
> +      install -m 0755 -o "${cfg.user}" -g "${cfg.group}" -d "${cfg.dataDir}"

is this still needed in ipfs 0.5.1? ideally we would get some more diagnostics and report this as a bug
