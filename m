From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Fri, 13 Sep 2019 15:16:44 +0000
Message-ID: <66978.rc324242322@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r324242322
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,165 @@
> [...]
> +        serviceConfig = {
> +          Type = "oneshot";
> +        };
> +      };
> +
> +    }
> +    /* Give nice error messages if a user tries to turn off mutable users and enable
> +     * root password or SSH key fetching from Digital Ocean

Want to remove these defaults+assertions because `mutableUsers=false` does not imply that `/root/.ssh` is readonly, nor even `/etc/shadow`. In fact, enabling these settings is a likely motivation/reason for a server to use `mutableUsers=false` in the first place, so that it can provide auth details in some way other than via the nixos config.
