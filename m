From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xandikos: add tests and module
Date: Tue, 07 Jan 2020 03:19:46 +0000
Message-ID: <76178.rc363577247@nixpkgs.nixlore.dev>
In-Reply-To: <76178.patch.c9ca370e327c@nixpkgs.nixlore.dev>
References: <76178@nixpkgs.nixlore.dev> <76178.patch.c9ca370e327c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76178#discussion_r363577247
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
> @@ -0,0 +1,94 @@
> [...]
> +      };
> +
> +    };
> +
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

Does this need to be in the users environment? If not this can be removed
