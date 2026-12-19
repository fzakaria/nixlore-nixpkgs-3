From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Sat, 19 Dec 2026 21:21:36 +0000
Message-ID: <593588.rc4989996965@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r4989996965
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219212136.j5l_Rkk1OgNM_MNnuakigcE2d5FxJYcpasE91Q_ZoVU@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,308 @@
> [...]
> +
> +    group = lib.mkOption {
> +      type = lib.types.str;
> +      default = "cleanuparr";
> +      description = "Group under which Cleanuparr runs.";
> +    };
> +
> +    settings = {

I think it would be easier and better future-proof if we turn settings into an env var mapping since we already do this manually for the user.
Instead of `port` the key becomes `PORT`. You can use a `type = types.submodule { freeformType = types.attrsOf (types.nullOr types.str); };` and then still specify the ones you want in the module and just put all this in the systemd unit's environment. Now the user's usage matches the docs directly (env var to env var) and they know to just add more env vars to settings as that's where they're already doing it.
