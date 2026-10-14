From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Wed, 14 Oct 2026 18:12:10 +0000
Message-ID: <573943.rc4274521902@nixpkgs.nixlore.dev>
In-Reply-To: <573943.patch.1f02d26a72e9@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev> <573943.patch.1f02d26a72e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r4274521902
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014181210.SXOLJpG4zRAQQ5IQFgp8TGgPZDMV8RgX_Z3HTFSMGXs@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -15,10 +15,17 @@ let
> [...]
> -    serviceDirectories = cfg.packages;
> +    serviceDirectories = map (x: x.pkg) (genericClosure {
> +      startSet = map (pkg: {
> +        key = "${pkg}";
> +        inherit pkg;
> +      }) cfg.packages;
> +      operator = _: [ ];
> +    });

What case is this handling? I don’t understand.
