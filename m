From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ACME: default to Let's Encrypt's staging CA.
Date: Thu, 02 Nov 2017 08:54:24 +0000
Message-ID: <31122.rc148470802@nixpkgs.nixlore.dev>
In-Reply-To: <31122.patch.4c5b9f442ce9@nixpkgs.nixlore.dev>
References: <31122@nixpkgs.nixlore.dev> <31122.patch.4c5b9f442ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31122#discussion_r148470802
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -177,7 +190,9 @@ in
>                  cmdline = [ "-v" "-d" domain "--default_root" data.webroot "--valid_min" cfg.validMin ]
>                            ++ optionals (data.email != null) [ "--email" data.email ]
>                            ++ concatMap (p: [ "-f" p ]) data.plugins
> -                          ++ concatLists (mapAttrsToList (name: root: [ "-d" (if root == null then name else "${name}:${root}")]) data.extraDomains);
> +                          ++ concatLists (mapAttrsToList (name: root: [ "-d" (if root == null then name else "${name}:${root}")]) data.extraDomains)
> +                          ++ (if cfg.production then []
> +                              else ["--server" "https://acme-staging.api.letsencrypt.org/directory"]);

~~That change would at least requiring a release note entry.~~ 

UPDATE: now production defaults to `true` so old behavior is restored.
