From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firewall: Add support for arbitrary rules for input, output and forward
Date: Sun, 12 Feb 2017 00:40:29 +0000
Message-ID: <12940.rc100680459@nixpkgs.nixlore.dev>
In-Reply-To: <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
References: <12940@nixpkgs.nixlore.dev> <12940.patch.666b0b20d5ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12940#discussion_r100680459
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -366,6 +486,157 @@ in
> [...]
> +      };
> +      default = {};
> +      description = ''
> +        Set the default policies of the main filter chains
> +      '';
> +    };
> +
> +    networking.firewall.rules = mkOption {

Nixifying the FW rules seems like a great idea (imho).
However #22586 does that as well (IIRC), i.e. we have to compare/merge them.
