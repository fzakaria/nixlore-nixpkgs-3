From: "pukkamustard" <pukkamustard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/guix: init at 1.0.0
Date: Sun, 05 May 2019 10:44:14 +0000
Message-ID: <56430.rc281015500@nixpkgs.nixlore.dev>
In-Reply-To: <56430.rc280992074@nixpkgs.nixlore.dev>
References: <56430@nixpkgs.nixlore.dev> <56430.rc280992074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56430#discussion_r281015500
X-GitHub-Login: pukkamustard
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

Hm. This might be tricky.

I think merging would be a non-op. The [Guix Store database](https://www.gnu.org/software/guix/manual/en/html_node/The-Store.html) (located in `/var/guix/db`) would not be updated with new stuff added to `/gnu/store` and guix would probably garbage collect it away. The database would need to be updated, but that seems a bit far out.

Guix can install an update of the guix binary into the `/gnu/store` and will then use that. Weird things might happen when guix in `/gnu/store` is of a different version than guix in `/nix/store`.
