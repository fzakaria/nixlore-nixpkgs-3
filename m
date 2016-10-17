From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bareos: add service module for bareos
Date: Mon, 17 Oct 2016 10:33:16 +0000
Message-ID: <19607.rc83616924@nixpkgs.nixlore.dev>
In-Reply-To: <19607.patch.1bd67c99a563@nixpkgs.nixlore.dev>
References: <19607@nixpkgs.nixlore.dev> <19607.patch.1bd67c99a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19607#discussion_r83616924
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bareos.nix b/nixos/modules/services/backup/bareos.nix
> @@ -0,0 +1,292 @@
> [...]
> +        '';
> +      };
> +
> +      listen = mkOption {
> +        type = with types; listOf (submodule {
> +          options = {
> +            protocol = mkOption {
> +              type = types.nullOr types.str;

You should probably use `types.enum` for this.
