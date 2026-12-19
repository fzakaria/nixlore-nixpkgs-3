From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Sat, 19 Dec 2026 21:17:36 +0000
Message-ID: <593588.rc4989983112@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r4989983112
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219211736.v7u9jo0Dm1qYKWS2waI2P4Du_GJYxO0QAbBwCCkAztI@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,308 @@
> [...]
> +            }
> +          ];
> +        };
> +
> +    # Owns dataDir/logsDir regardless of whether they're left at their
> +    # defaults or pointed somewhere custom by the user.
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.dataDir} 0750 ${cfg.user} ${cfg.group} - -"

```suggestion
      "d ${cfg.dataDir} :0750 ${cfg.user} ${cfg.group} - -"
```
We should probably [prefix the mode with `:`](https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html#Mode) to avoid changing permissions on a user's existing data dir, assuming they have it how they already want it.
