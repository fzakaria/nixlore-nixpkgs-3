From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace simp-le with lego and support DNS-01 challenge
Date: Mon, 13 Jan 2020 15:11:53 +0000
Message-ID: <77578.rc365855991@nixpkgs.nixlore.dev>
In-Reply-To: <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
References: <77578@nixpkgs.nixlore.dev> <77578.patch.636eb2315755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77578#discussion_r365855991
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -204,27 +229,48 @@ in
> [...]
> -                cmdline = [ "-v" "-d" data.domain "--default_root" data.webroot "--valid_min" cfg.validMin ]
> -                          ++ optionals (data.email != null) [ "--email" data.email ]
> -                          ++ concatMap (p: [ "-f" p ]) data.plugins
> -                          ++ concatLists (mapAttrsToList (name: root: [ "-d" (if root == null then name else "${name}:${root}")]) data.extraDomains)
> +                email = if data.email == null then cfg.email else data.email;
> +                globalOpts = [ "-d" data.domain "--email" email "--path" "." ]
> +                          ++ optionals (cfg.acceptTerms) [ "--accept-tos" ]
> +                          ++ optionals (data.dnsProvider != null && !cfg.dnsPropagationCheck) [ "--dns.disable-cp" ]

```suggestion
                          ++ optionals (data.dnsProvider != null && !data.dnsPropagationCheck) [ "--dns.disable-cp" ]
```
