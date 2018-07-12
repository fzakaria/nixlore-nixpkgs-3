From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Thu, 12 Jul 2018 07:20:04 +0000
Message-ID: <39232.rc201931929@nixpkgs.nixlore.dev>
In-Reply-To: <39232.rc201859569@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev> <39232.rc201859569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#discussion_r201931929
X-GitHub-Login: andir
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

I see the point of the ageing cipher selection and having to maintain them. As @grahamc said we will "inevitably become out of sync" with whatever options one might deem as the holy grail of secure defaults.

BUT I also would argue that we need sane defaults. The defaults supplied by OpenSSH are probably not was many people would prefer.

I agree with Graham that if we have a "secure" profile that should be the default. If we had a "paranoid" profile that could be opt-in. If you have to downgrade your settings then you would disable the profile (`services.openssh.server.profiles.default.enable = false`, or some better option) and/or just define your custom list of algorithms.

How about we attempt to remove old (and "insecure") algorithms instead with the `-` qualifier? That would potentially allow new ciphers (which should be more secure?!?) to be picked up while we can easily disable ciphers as required.

I am not really happy with my proposal either. I would really like that the people dealing with the OpenSSH packaging would also maintain this list. They should come across changes in ciphersuites while reading the change logs anyway. The problem there is that it is yet another burden for a small number of people...
