From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Thu, 19 Mar 2020 17:00:55 +0000
Message-ID: <82603.rc395180081@nixpkgs.nixlore.dev>
In-Reply-To: <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev> <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#discussion_r395180081
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -10,123 +10,192 @@ in
> [...]
>        mkdir -p /root/.ssh
>        ${concatStrings (map (key: ''
>          echo ${escapeShellArg key} >> /root/.ssh/authorized_keys
>        '') cfg.authorizedKeys)}
> 
> -      dropbear -s -j -k -E -p ${toString cfg.port} ${optionalString (cfg.hostRSAKey == null && cfg.hostDSSKey == null && cfg.hostECDSAKey == null) "-R"}
> +      ${flip concatMapStrings cfg.hostKeys (k: ''
> +        if [ -f "${initrdKeyPath k}" ]; then

The increase in initrd size from including `ssh-keygen` is only 196 KiB, so I don't think the complexity of the additional Nix logic that would be required is worthwhile.
