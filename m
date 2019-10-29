From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 12:06:43 +0000
Message-ID: <72029.rc340035902@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r340035902
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,120 @@
> [...]
> +            type = lib.types.str;
> +            default = config.security.tpm2.tssUser;
> +          };
> +
> +          package = lib.mkOption {
> +            description = "tpm2-abrmd package to use";
> +            type = lib.types.package;
> +            default = pkgs.tpm2-abrmd;

This needs `defaultText = "pkgs.tmp2-abrmd"` as well to render correctly in the manual
