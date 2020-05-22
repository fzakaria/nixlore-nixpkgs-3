From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/documentation: add option to generate caches
Date: Fri, 22 May 2020 09:26:47 +0000
Message-ID: <86489.rc429141021@nixpkgs.nixlore.dev>
In-Reply-To: <86489.rc422545716@nixpkgs.nixlore.dev>
References: <86489@nixpkgs.nixlore.dev> <86489.rc422545716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86489#discussion_r429141021
X-GitHub-Login: rnhmjoj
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

@lheckemann That would be the best option but what about non-NixOS users?
If /etc/man_db.conf doesn't exist I don't think mandb programs will work at all (see https://github.com/NixOS/nixpkgs/issues/12097#issuecomment-168962194).
On debian there is no `man_db.conf`: the file is called `/etc/manpath.config`.
