From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: adjust renewal timer options
Date: Sun, 23 Feb 2020 13:54:40 +0000
Message-ID: <80856.rc383006216@nixpkgs.nixlore.dev>
In-Reply-To: <80856.rc383003534@nixpkgs.nixlore.dev>
References: <80856@nixpkgs.nixlore.dev> <80856.rc383003534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80856#discussion_r383006216
X-GitHub-Login: m1cr0man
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

I spent an unreasonable amount of time thinking about this already. There's just a lot of different ways to configure your certs (multiple places for email, implicit selection between dns and http for example). Maybe using some of the lib.optional* functions would help clean it up a bit. The fact that you need 2 separate strings for "run" and "renew" is a bit annoying too.
