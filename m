From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Sat, 07 Dec 2019 21:30:52 +0000
Message-ID: <75103.rc355144972@nixpkgs.nixlore.dev>
In-Reply-To: <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.patch.25503db8e845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355144972
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/spacecookie.nix b/nixos/modules/services/networking/spacecookie.nix
> @@ -0,0 +1,87 @@
> [...]
> +        group = defaultUser;
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.user == defaultUser) {
> +      ${defaultUser} = {};
> +    };
> +  };

What kind of state does the application persist in general?

If it persists nothing, or could be restricted to `/var/lib/spacecookie/…`, it might be perfectly fine to just let it run with `DynamicUser=true`, and not worry about setting up users and groups manually at all.
