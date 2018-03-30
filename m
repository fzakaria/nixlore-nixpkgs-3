From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi, nixos/unifi: support LTS (5.6.36) and release (5.7.20)
Date: Fri, 30 Mar 2018 19:02:53 +0000
Message-ID: <37799.rc178352273@nixpkgs.nixlore.dev>
In-Reply-To: <37799.patch.93e69fbd2c18@nixpkgs.nixlore.dev>
References: <37799@nixpkgs.nixlore.dev> <37799.patch.93e69fbd2c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37799#discussion_r178352273
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -41,6 +41,30 @@ in
> [...]
> +      type = types.package;
> +      default = pkgs.jre8;
> +      description = ''
> +        The JRE package to use. Check the release notes to ensure it is supported.
> +      '';
> +    };
> +
> +    services.unifi.unifi = mkOption {

I'd prefer this being called `package`
