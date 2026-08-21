From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services.chrony: new option `keyFile`
Date: Fri, 21 Aug 2026 17:17:44 +0000
Message-ID: <548902.rc3832244606@nixpkgs.nixlore.dev>
In-Reply-To: <548902.patch.0f99714a7a4e@nixpkgs.nixlore.dev>
References: <548902@nixpkgs.nixlore.dev> <548902.patch.0f99714a7a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548902#discussion_r3832244606
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260821171744.P5VTXY7qLz5lv7CniGRwkjZHVG3-QF-eWV24OIXdD18@z>

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -152,6 +151,26 @@ in
>          '';
>        };
>  
> +      keyFile = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;

Maybe this should default to `${stateDir}/chrony.keys` and have the tmpfile rule be conditional in order to stay backwards compatible?

If not, this should probably have a release note in the breaking changes section.
