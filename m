From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 19 Jan 2020 16:18:28 +0000
Message-ID: <77578.rc368305421@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r368305421
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -111,6 +96,31 @@ let
> [...]
> +        example = "/var/src/secrets/example.org-route53-api-token";
> +      };
> +
> +      dnsPropagationCheck = mkOption {
> +        type = types.bool;
> +        default = true;
> +        description = ''
> +          Toggles LEGo DNS propagation check, which is used alongside DNS-01

Legos name just seems to be lowercased, see for example the documentation https://go-acme.github.io/lego/installation/.
```suggestion
          Toggles lego DNS propagation check, which is used alongside DNS-01
```
