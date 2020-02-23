From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Sun, 23 Feb 2020 13:18:44 +0000
Message-ID: <80856.rc383003534@nixpkgs.nixlore.dev>
In-Reply-To: <80856.patch.7b14bbd7342c@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev> <80856.patch.7b14bbd7342c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#discussion_r383003534
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -288,8 +305,11 @@ in
> [...]
>                            ++ optionals (cfg.server != null || data.server != null) ["--server" (if data.server == null then cfg.server else data.server)];
> -                runOpts = escapeShellArgs (globalOpts ++ [ "run" ]);
> -                renewOpts = escapeShellArgs (globalOpts ++ [ "renew" "--days" (toString cfg.validMinDays) ]);
> +                certOpts = optionals data.mustStaple [ "--must-staple" ];
> +                runOpts = escapeShellArgs (globalOpts ++ [ "run" ] ++ certOpts);
> +                renewOpts = escapeShellArgs (globalOpts ++
> +                  [ "renew" "--days" (toString cfg.validMinDays) ] ++
> +                  certOpts ++ data.additionalLegoRenewFlags);

`globalOpts`, `certOpts`, `runOpts`, and `renewOpts` - each of which is determined by a load of module options. I worry the code is becoming too complicated to properly test against all potential regressions on future changes.

Anyone have any ideas to simplify this, all while adding the flexibility @emilazy has added here? :man_shrugging:
