From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Wed, 06 Nov 2019 18:56:41 +0000
Message-ID: <72860.rc343269101@nixpkgs.nixlore.dev>
In-Reply-To: <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.patch.eee5986ac3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r343269101
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/gnome-photos.nix b/nixos/tests/installed-tests/gnome-photos.nix
> @@ -0,0 +1,35 @@
> [...]
> +        '';
> +      })
> +    ];
> +    services.dbus.packages = with pkgs; [ gnome-photos ];
> +  };
> +
> +  extraTestScript = ''
> +    # dogtail needs accessibility enabled

In the future, we should probably have a module for this. Depends on https://github.com/NixOS/nixpkgs/issues/54150
