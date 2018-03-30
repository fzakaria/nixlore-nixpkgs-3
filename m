From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi, nixos/unifi: support LTS (5.6.36) and release (5.7.20)
Date: Fri, 30 Mar 2018 19:06:16 +0000
Message-ID: <37799.rc178353187@nixpkgs.nixlore.dev>
In-Reply-To: <37799.patch.93e69fbd2c18@nixpkgs.nixlore.dev>
References: <37799@nixpkgs.nixlore.dev> <37799.patch.93e69fbd2c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37799#discussion_r178353187
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -41,6 +41,30 @@ in
> [...]
> +      description = ''
> +        The JRE package to use. Check the release notes to ensure it is supported.
> +      '';
> +    };
> +
> +    services.unifi.unifi = mkOption {
> +      type = types.package;
> +      default = pkgs.unifiLTS;

You need to add `defaultText = "pkgs.unifiLTS";` to make sure that the manual does not depend on `unifiLTS` (which is the error in the PR CI status), same for the other package options.
