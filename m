From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/qt: extend
Date: Tue, 31 Mar 2020 20:29:16 +0000
Message-ID: <80866.rc401195048@nixpkgs.nixlore.dev>
In-Reply-To: <80866.patch.7a4b102b8ae4@nixpkgs.nixlore.dev>
References: <80866@nixpkgs.nixlore.dev> <80866.patch.7a4b102b8ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80866#discussion_r401195048
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
> @@ -0,0 +1,259 @@
> [...]
> +          message = "`qt.font` and `qt.iconTheme` are only supported by kde platform.";
> +        }
> +      ];
> +      environment.variables.QT_QPA_PLATFORMTHEME = "qgnomeplatform";
> +      # TODO: make this optional once https://github.com/NixOS/nixpkgs/issues/54150 is fixed
> +      # qgnomeplatform reads theme and other settings from dconf db
> +      environment.variables.QT_STYLE_OVERRIDE = cfg.style.name;
> +      environment.variables.XDG_DATA_DIRS = [ "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}" ];

```suggestion
```

I'm going to merge https://github.com/NixOS/nixpkgs/pull/83245, so we won't need this.
It's also a bad idea to set XDG_DATA_DIRS in general like this.
