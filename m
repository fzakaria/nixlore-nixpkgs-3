From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 29 Oct 2019 12:11:50 +0000
Message-ID: <72029.rc340038032@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r340038032
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +      users.groups = lib.mkIf (cfg.tssGroup != null) {
> +        "${cfg.tssGroup}" = {};
> +      };
> +    }
> +    (lib.mkIf cfg.abrmd.enable {
> +      systemd.services."tpm2-abrmd" = {
> +        enable = true;

Can be removed as it's the default
