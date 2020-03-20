From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Fri, 20 Mar 2020 03:46:47 +0000
Message-ID: <82603.rc395427949@nixpkgs.nixlore.dev>
In-Reply-To: <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev> <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#discussion_r395427949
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

To clarify, I was referring to

> Thus, whether `ssh-keygen` be included into `initrd` is known at nix evaluation time, and it might be excluded if not needed.

which didn't seem worth the required additional Nix logic to me. (But again, I'm happy to just remove the `ssh-keygen` support if people are okay breaking compatibility with existing configurations that don't set any host keys.)
