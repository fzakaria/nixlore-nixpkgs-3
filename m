From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update: easyjson, hydron, meguca, nodePackages: meguca; Improve: quicktemplate
Date: Thu, 02 Aug 2018 21:20:48 +0000
Message-ID: <43792.rc207378282@nixpkgs.nixlore.dev>
In-Reply-To: <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
References: <43792@nixpkgs.nixlore.dev> <43792.patch.d49b5bdfb9f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43792#discussion_r207378282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hydron.nix b/nixos/modules/services/web-servers/hydron.nix
> @@ -25,6 +27,34 @@ in with lib; {
> [...]
> +      default = "/run/keys/hydron-password-file";
> +      example = "/home/okina/hydron/keys/pass";
> +      description = "Password file for the hydron database.";
> +    };
> +
> +    postgresArgs = mkOption {
> +      type = types.str;
> +      default = "user=hydron password=" + cfg.password + " dbname=hydron sslmode=disable";

This would rebuild the manual every time one changes the password. Assign a default in the config section with `mkDefault` or use `defaultText = ` to avoid that.
