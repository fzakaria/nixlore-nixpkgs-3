From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.xserver.imwheel: add module
Date: Mon, 21 Oct 2019 10:33:31 +0000
Message-ID: <71052.rc336945969@nixpkgs.nixlore.dev>
In-Reply-To: <71052.rc336804449@nixpkgs.nixlore.dev>
References: <71052@nixpkgs.nixlore.dev> <71052.rc336804449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71052#discussion_r336945969
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/imwheel.nix b/nixos/modules/services/x11/imwheel.nix
> @@ -0,0 +1,72 @@
> [...]
> +        };
> +      };
> +    };
> +
> +    config = mkIf cfg.enable {
> +      environment.systemPackages = with pkgs; [ imwheel ];
> +
> +      nixpkgs.overlays = singleton (self: super: {

yes that would be an option but it requires change in the definition of the package.
