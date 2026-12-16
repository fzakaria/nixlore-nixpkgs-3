From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: RFC 42 compliance
Date: Wed, 16 Dec 2026 15:34:38 +0000
Message-ID: <548689.rc4948533638@nixpkgs.nixlore.dev>
In-Reply-To: <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
References: <548689@nixpkgs.nixlore.dev> <548689.patch.5d430012ea91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548689#discussion_r4948533638
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -251,6 +350,54 @@ in
> [...]
> +      }
> +      {
> +        cond = lib.any (x: x ? isSystem) (lib.attrValues cfg.appConfig);
> +        msg = "Obsolete option `services.geoclue2.appConfig.<name>.isSystem' is used. It was renamed to `services.geoclue2.appConfig.<name>.system'.";
> +      }
> +    ];
> +
> +    services.geoclue2.appConfig = lib.mkDefault {

`mkDefault` currently applies to the whole attr set, so this doesn't merge as expected when `appConfig` is redefined with a different priority.

E.g. with something like `appConfig.foo = lib.mkDefault { allowed = true; }`, all these defaults are dropped.
