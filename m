From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add crypto options
Date: Mon, 08 Jun 2020 19:05:44 +0000
Message-ID: <41798.rc436930606@nixpkgs.nixlore.dev>
In-Reply-To: <41798.patch.1086ae52fbf3@nixpkgs.nixlore.dev>
References: <41798@nixpkgs.nixlore.dev> <41798.patch.1086ae52fbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41798#discussion_r436930606
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -199,6 +199,33 @@ in
> [...]
>        };
>  
> +      kexAlgorithms = mkOption {
> +        type = types.nullOr (types.listOf types.str);
> +        default = null;
> +        example = [ "curve25519-sha256@libssh.org" "diffie-hellman-group-exchange-sha256" ];
> +        description = ''
> +          Specifies the available KEX (Key Exchange) algorithms. Multiple algorithms must be comma-separated.

The "Multiple algorithms must be comma-separated" part isn't relevant for the option and can be removed. Same for the other options.
