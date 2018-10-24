From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.sway-beta: module init (temporary until sway-beta becomes sway-1.0)
Date: Wed, 24 Oct 2018 15:58:18 +0000
Message-ID: <48916.rc227853876@nixpkgs.nixlore.dev>
In-Reply-To: <48916.patch.da960bb8992f@nixpkgs.nixlore.dev>
References: <48916@nixpkgs.nixlore.dev> <48916.patch.da960bb8992f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48916#discussion_r227853876
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -0,0 +1,33 @@
> [...]
> +      description = ''
> +        The package that will be used for sway.
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ swayPackage ];

IIRC `xwayland` is required in `environment.systemPackages` (or PATH) for XWayland support (didn't test this but yesterday I got an error message without it). Maybe we should keep `extraPackages` (we could also suggest termite, rofi, ...) via the examples)?
