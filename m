From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sun, 05 May 2019 11:07:46 +0000
Message-ID: <56430.rc281016390@nixpkgs.nixlore.dev>
In-Reply-To: <56430.rc280992074@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.rc280992074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r281016390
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

Well do we want to put guix in the nix-store at all?
Maybe just add the guix in `/gnu/store` to `PATH`.
