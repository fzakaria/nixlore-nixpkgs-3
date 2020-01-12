From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Sun, 12 Jan 2020 21:54:48 +0000
Message-ID: <77578.rc365613965@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r365613965
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -204,27 +229,48 @@ in
> [...]
> +                spath = "/var/lib/acme/.lego";
>                  rights = if data.allowKeysForGroup then "750" else "700";
> -                cmdline = [ "-v" "-d" data.domain "--default_root" data.webroot "--valid_min" cfg.validMin ]
> -                          ++ optionals (data.email != null) [ "--email" data.email ]
> -                          ++ concatMap (p: [ "-f" p ]) data.plugins
> -                          ++ concatLists (mapAttrsToList (name: root: [ "-d" (if root == null then name else "${name}:${root}")]) data.extraDomains)
> +                email = if data.email == null then cfg.email else data.email;
> +                globalOpts = [ "-d" data.domain "--email" email "--path" "." ]

A quick note on `--path .`. Somewhere between lego 3.0.2 and lego 3.2.0, the default path changed from `./.lego` to `~/.lego`. I had to add this statement so that lego always runs in the service's `WorkingDirectory`.
