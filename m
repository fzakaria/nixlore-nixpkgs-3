From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Wed, 11 Jul 2018 22:28:24 +0000
Message-ID: <39232.rc201859438@nixpkgs.nixlore.dev>
In-Reply-To: <39232.patch.ee3fd4ad53ba@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev> <39232.patch.ee3fd4ad53ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#discussion_r201859438
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -213,6 +213,65 @@ in
> [...]
> +        default = [
> +          "chacha20-poly1305@openssh.com"
> +          "aes256-gcm@openssh.com"
> +          "aes128-gcm@openssh.com"
> +          "aes256-ctr"
> +          "aes192-ctr"
> +          "aes128-ctr"
> +        ];

this option,
