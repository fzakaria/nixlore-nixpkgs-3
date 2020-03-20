From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: switch from Dropbear to OpenSSH
Date: Fri, 20 Mar 2020 08:21:03 +0000
Message-ID: <82603.rc395489116@nixpkgs.nixlore.dev>
In-Reply-To: <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
References: <82603@nixpkgs.nixlore.dev> <82603.patch.d930466b7728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82603#discussion_r395489116
X-GitHub-Login: Mic92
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

I think we can just make it mandatory to have at least one key. From the current standpoint I don't see any good reason to regenerate it in the initrd except for convince of not having to generate a key, but in fact ignoring changing ssh host keys is more annoying in my opinion.
Regenerating keys on each boot does not provide a lot security over using telnet since a potential attacker in the same network could come up with its own server.
