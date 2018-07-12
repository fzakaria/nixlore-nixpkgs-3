From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Thu, 12 Jul 2018 11:15:07 +0000
Message-ID: <39232.rc201997636@nixpkgs.nixlore.dev>
In-Reply-To: <39232.rc201859569@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev> <39232.rc201859569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#discussion_r201997636
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -363,14 +422,9 @@ in
> [...]
> -        # https://wiki.mozilla.org/Security/Guidelines/OpenSSH#Modern_.28OpenSSH_6.7.2B.29
> -
> -        KexAlgorithms curve25519-sha256@libssh.org,diffie-hellman-group-exchange-sha256
> -        Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
> -        MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-512,hmac-sha2-256,umac-128@openssh.com
> +        KexAlgorithms ${concatStringsSep "," cfg.kexAlgorithms}
> +        Ciphers ${concatStringsSep "," cfg.ciphers}
> +        MACs ${concatStringsSep "," cfg.macs}

(Maybe stupid) idea: have some tag we can grep for in the source code saying “This will need to be reviewed before XXXX-XX-XX and every Y months/years”, and have someone setup a cron to automatically warn when XXXX-XX-XX is passed without this tag being updated?

This would simplify maintenance of such lists, for which I guess OpenSSH wouldn't be the sole user. And I don't think there is a big hurry for upgrade (or else everyone will hear about it): from my limited experience, when a cipher breaks, it breaks slowly over time, and not in a few months. Like, everyone have known for a while that SHA1 is not really secure, yet it still stays relatively OK for quite a lot of use cases.
