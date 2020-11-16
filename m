From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sourcehut: include module
Date: Mon, 16 Nov 2020 04:15:53 +0000
Message-ID: <65109.rc523891218@nixpkgs.nixlore.dev>
In-Reply-To: <65109.rc444137043@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev> <65109.rc444137043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109#discussion_r523891218
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +      default = "/var/sourcehut";
> +      description = ''
> +        Root state path for the sourcehut network.
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      type = with types; attrsOf (attrsOf (nullOr (either bool (either int (either float (either str path))))));

I think he meant an example maybe?
