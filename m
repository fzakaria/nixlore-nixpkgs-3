From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add plotinus and module
Date: Tue, 13 Feb 2018 21:09:23 +0000
Message-ID: <34919.rc168001594@nixpkgs.nixlore.dev>
In-Reply-To: <34919.rc167997598@nixpkgs.nixlore.dev>
References: <34919@nixpkgs.nixlore.dev> <34919.rc167997598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34919#discussion_r168001594
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/plotinus.nix b/nixos/modules/programs/plotinus.nix
> @@ -0,0 +1,31 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    environment.variables.GSETTINGS_SCHEMA_DIR = "${pkgs.plotinus}/share/gsettings-schemas/plotinus-0.2.0/glib-2.0/schemas";

That sounds like a good idea.  But I don't know how to use XDG_DATA_DIRS in this context as it gives me an error that it is specified by another module.
