From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi, nixos/unifi: support LTS (5.6.36) and release (5.7.20)
Date: Tue, 17 Apr 2018 02:33:53 +0000
Message-ID: <37799.rc181937768@nixpkgs.nixlore.dev>
In-Reply-To: <37799.rc178353187@nixpkgs.nixlore.dev>
References: <37799@nixpkgs.nixlore.dev> <37799.rc178353187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37799#discussion_r181937768
X-GitHub-Login: badmutex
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

Thank you for pointing that out! I did not know about `defaultText`.
