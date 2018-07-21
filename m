From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: custom config key types
Date: Sat, 21 Jul 2018 09:06:30 +0000
Message-ID: <40686.rc204206579@nixpkgs.nixlore.dev>
In-Reply-To: <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
References: <40686@nixpkgs.nixlore.dev> <40686.patch.05bc5fed2886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40686#discussion_r204206579
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -62,6 +62,29 @@ in
> [...]
> +        example = [ "ssh-ed25519" "ssh-rsa" ];
> +        description = ''
> +          Specifies the key types that will be used for public key authentication.
> +        '';
> +      };
> +
> +      hostKeyAlgorithms = mkOption {
> +        type = types.nullOr (types.listOf types.str);

The type of those can be just `types.listOf types.str`, then an empty list replaces the null case.
