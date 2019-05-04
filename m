From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sat, 04 May 2019 18:56:56 +0000
Message-ID: <56430.rc280992074@nixpkgs.nixlore.dev>
In-Reply-To: <56430.patch.2958a38470cb@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.patch.2958a38470cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r280992074
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/guix.nix b/nixos/modules/services/development/guix.nix
> @@ -0,0 +1,118 @@
> [...]
> +      };
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    system.activationScripts.guix = ''
> +
> +      # copy initial /gnu/store
> +      if [ ! -d /gnu/store ]

This breaks when updating`guix-binary`. Its new packaged `/gnu/store` doesn't get copied.
I think merging them wouldn't be harmful because the store paths don't change. I.e. we could always rsync from the package to the gnu-store. I also don't expect the daemon to be restarted a lot.

Maybe someone else has a better idea.
