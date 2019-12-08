From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Sun, 08 Dec 2019 17:55:09 +0000
Message-ID: <75103.rc355203272@nixpkgs.nixlore.dev>
In-Reply-To: <75103.rc355144972@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev> <75103.rc355144972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#discussion_r355203272
X-GitHub-Login: sternenseemann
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

Good suggestions, this should work fine, as it doesn't depend on any state except for the saved directory and the config file.

How would restriction work? It needs to access `/srv/gopher` and the config file from `/nix/store/...`
