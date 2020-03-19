From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Thu, 19 Mar 2020 22:26:36 +0000
Message-ID: <82603.rc395354037@nixpkgs.nixlore.dev>
In-Reply-To: <82603.rc395337704@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev> <82603.rc395337704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#discussion_r395354037
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-ssh.nix b/nixos/modules/system/boot/initrd-ssh.nix
> @@ -10,123 +10,192 @@ in
> [...]
> -      dropbear -s -j -k -E -p ${toString cfg.port} ${optionalString (cfg.hostRSAKey == null && cfg.hostDSSKey == null && cfg.hostECDSAKey == null) "-R"}
> +      ${flip concatMapStrings cfg.hostKeys (k: ''
> +        if [ -f "${initrdKeyPath k}" ]; then
> +          # keys from Nix store are world-readable, which sshd doesn't like
> +          chmod 0600 "${initrdKeyPath k}"
> +        else
> +          # TODO: Fix duplication with nixos/modules/services/networking/ssh/sshd.nix
> +          ssh-keygen \

¯\\\_(ツ)_/¯

It matches the behaviour of the previous dropbear implementation; removing it would break what I assume is the most common configuration of the module (not specifying any host keys). I don't use it myself and am happy to remove it if people don't care for the complexity, though.
