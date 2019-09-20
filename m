From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ttyd: init
Date: Fri, 20 Sep 2019 20:10:36 +0000
Message-ID: <68604.rc326785456@nixpkgs.nixlore.dev>
In-Reply-To: <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
References: <68604@nixpkgs.nixlore.dev> <68604.patch.6b3cc03b4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68604#discussion_r326785456
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/ttyd.nix b/nixos/modules/services/web-servers/ttyd.nix
> @@ -0,0 +1,202 @@
> [...]
> +      };
> +
> +      password = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          Password for basic authentication.
> +          Warning: this is stored in cleartext in the Nix store!

A `passwordFile` option would be better, this can then be a path like `/var/lib/keys/ttyd-password` so it won't be in the nix store. You'll have to `cat` this file in a script in order to pass it to the command then.
