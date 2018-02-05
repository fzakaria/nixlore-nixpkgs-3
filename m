From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rspamd: worker configuration, socket activation and tests
Date: Mon, 05 Feb 2018 18:06:06 +0000
Message-ID: <34562.rc166057613@nixpkgs.nixlore.dev>
In-Reply-To: <34562.rc165998577@nixpkgs.nixlore.dev>
References: <34562@nixpkgs.nixlore.dev> <34562.rc165998577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34562#discussion_r166057613
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -1,14 +1,149 @@
> [...]
> +      type = mkOption {
> +        type = types.nullOr (types.enum [
> +          "normal" "controller" "fuzzy_storage" "proxy" "lua"
> +        ]);
> +        description = "The type of this worker";
> +      };
> +      bindSockets = mkOption {
> +        type = types.listOf (types.either types.str (types.submodule bindSocketOpts));

Should be fixed now
