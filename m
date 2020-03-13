From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 13 Mar 2020 15:17:53 +0000
Message-ID: <72029.rc392292846@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r392292846
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,175 @@
> [...]
> +        (lib.getLib cfg.pkcs11.package)
> +      ];
> +
> +      services.udev.extraRules = lib.mkIf cfg.applyUdevRules
> +        (udevRules cfg.tssUser cfg.tssGroup);
> +
> +      # Create the tss user and group only if the default value is used
> +      users.users.${cfg.tssUser} = lib.mkIf (cfg.tssUser == "tss") {};

Need to also set `isSystemUser = true;` here, and probably `group = cfg.tssGroup` (otherwise I don't think the systemd services runs under that group).
