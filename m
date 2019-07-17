From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Wed, 17 Jul 2019 00:53:29 +0000
Message-ID: <64309.rc304182158@nixpkgs.nixlore.dev>
In-Reply-To: <64309.rc304181102@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.rc304181102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304182158
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
> @@ -37,12 +39,44 @@ in
> [...]
> +      { assertion = lcfg.latitude != null && lcfg.longitude != null ||
> +                    lcfg.latitude == null && lcfg.longitude == null;
> +        message = "Either specify location.latitude and location.longitude or none at all."; }
> +    ];
> +
>      environment.sessionVariables.TZDIR = "/etc/zoneinfo";
> 
> +    services.geoclue2.enable = mkDefault (lcfg.latitude == null && lcfg.longitude == null);

So it ends up being something like `provider == "geoclue2" && latitude == null && longitude == null`?
