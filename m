From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/acme: switch to lego and support DNS challenge
Date: Fri, 08 Nov 2019 10:05:18 +0000
Message-ID: <63613.rc344100374@nixpkgs.nixlore.dev>
In-Reply-To: <63613.patch.5ea566dbddc8@nixpkgs.nixlore.dev>
References: <63613@nixpkgs.nixlore.dev> <63613.patch.5ea566dbddc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63613#discussion_r344100374
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -212,11 +212,14 @@ in
> [...]
> -                          ++ optionals (!cfg.production) ["--server" "https://acme-staging.api.letsencrypt.org/directory"];
> +                renewHook = pkgs.writeScript "lego-renew-hook" ''
> +                  touch /tmp/success
> +                '';
> +                globalOpts = optionals (!cfg.production) ["--server" "https://acme-staging-v02.api.letsencrypt.org/directory"]
> +                          ++ concatLists (mapAttrsToList (name: root: [ "--domains" name ]) data.extraDomains)
> +                          ++ [ "--domains" data.domain "--email" data.email "--accept-tos" ]
> +                          ++ (if data.dnsProvider != null then [ "--dns" data.dnsProvider ] else [ "--http.webroot" data.webroot ]);

pretty sure it should be:
`else [ "--http" "--http.webroot" data.webroot ]`
