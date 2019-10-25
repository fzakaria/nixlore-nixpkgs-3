From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: add module and test
Date: Fri, 25 Oct 2019 12:30:21 +0000
Message-ID: <71789.rc339027085@nixpkgs.nixlore.dev>
In-Reply-To: <71789.patch.230fc22e610a@nixpkgs.nixlore.dev>
References: <71789@nixpkgs.nixlore.dev> <71789.patch.230fc22e610a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71789#discussion_r339027085
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/openarena.nix b/nixos/modules/services/games/openarena.nix
> @@ -0,0 +1,60 @@
> [...]
> +        ];
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [
> +      openarena

Why is this required? Generally we don't add the package to the system environment unless explicitly required.
