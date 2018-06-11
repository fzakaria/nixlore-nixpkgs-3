From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add more ssh-keygen params
Date: Mon, 11 Jun 2018 09:47:15 +0000
Message-ID: <41745.rc194347280@nixpkgs.nixlore.dev>
In-Reply-To: <41745.patch.1846a85b77c6@nixpkgs.nixlore.dev>
References: <41745@nixpkgs.nixlore.dev> <41745.patch.1846a85b77c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41745#discussion_r194347280
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -195,8 +195,8 @@ in
>        hostKeys = mkOption {
>          type = types.listOf types.attrs;
>          default =
> -          [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; }
> -            { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; }
> +          [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; rounds = 100; openSSHFormat = true; }
> +            { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; rounds = 100; comment = "key comment"; }

Do we need these default values or should they go to examples?
