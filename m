From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Wed, 11 Jul 2018 23:22:02 +0000
Message-ID: <39232.rc201869072@nixpkgs.nixlore.dev>
In-Reply-To: <39232.rc201859569@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev> <39232.rc201859569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#discussion_r201869072
X-GitHub-Login: jeaye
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

The way I see it, these should either be provided by default, as they care now, or as a secure profile, which was the original discussion point which sparked me to originally do the work. However,

1. We should maintain these settings in _some_ profile, default or otherwise.
2. Should the secure settings not be the default settings?

Yes, this is additional work for NixOS security maintenance, but it's better for the security of every  NixOS user, by default, and it doesn't make anything harder for them.
