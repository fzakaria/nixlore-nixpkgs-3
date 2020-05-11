From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/documentation: add option to generate caches
Date: Mon, 11 May 2020 04:24:05 +0000
Message-ID: <86489.rc422772539@nixpkgs.nixlore.dev>
In-Reply-To: <86489.rc422545716@nixpkgs.nixlore.dev>
References: <86489@nixpkgs.nixlore.dev> <86489.rc422545716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86489#discussion_r422772539
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -187,7 +197,31 @@ in
> [...]
> +        ''
> +          # Manual pages paths for NixOS
> +          MANPATH_MAP /run/current-system/sw/bin /run/current-system/sw/share/man
> +          MANPATH_MAP /run/wrappers/bin          /run/current-system/sw/share/man
> +
> +          ${optionalString cfg.man.generateCaches ''
> +          # Generated manual pages cache for NixOS (immutable)
> +          MANDB_MAP /run/current-system/sw/share/man ${manualCache}

We can compile it with a hardcoded config (which is supported without a patch) that adds a `MANDB_MAP` to `/etc/mandb`. Then we set `environment.etc.mandb.source = manualCache`
