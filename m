From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Thu, 26 Aug 2021 12:26:28 +0000
Message-ID: <66415.rc696578933@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.978e73e5f4a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r696578933
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/crossfire-server.nix b/nixos/modules/services/games/crossfire-server.nix
> @@ -0,0 +1,121 @@
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to open ports in the firewall for the server.
> +      '';
> +    };
> +
> +    etc = mkOption {

This is a bit confusing. I think the author of the `xmr-stak` module did a great job when faced with the same problem:
https://github.com/NixOS/nixpkgs/blob/9463b5e932a15153c521cf7714ca8fcbb8560ae3/nixos/modules/services/misc/xmr-stak.nix#L29-L58

I especially like how they have a great `example` which makes it very clear how to use this option - no need to dig into the module source code.
