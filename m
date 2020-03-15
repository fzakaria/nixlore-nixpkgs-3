From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Sun, 15 Mar 2020 11:18:03 +0000
Message-ID: <72029.rc392663795@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc392292846@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc392292846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r392663795
X-GitHub-Login: lschuermann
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

Yes, totally forgot that, sorry.
