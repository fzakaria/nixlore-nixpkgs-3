From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg: add portal option
Date: Wed, 10 Jul 2019 23:07:22 +0000
Message-ID: <64575.rc302307312@nixpkgs.nixlore.dev>
In-Reply-To: <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
References: <64575@nixpkgs.nixlore.dev> <64575.patch.90b1197301eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64575#discussion_r302307312
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -0,0 +1,38 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config =
> +    let
> +      cfg=config.xdg.portal;
> +      portals=[pkgs.xdg-desktop-portal] ++ cfg.extraPortals;

`xdg-desktop-portal` itself isn't strictly speaking a *portal*, is it? Although we do certainly want to add it to systemd packages and dbus packages.
