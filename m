From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Theming options for Gtk and Qt
Date: Sun, 13 Oct 2019 11:27:31 +0000
Message-ID: <71079.rc334274143@nixpkgs.nixlore.dev>
In-Reply-To: <71079.patch.956c60eda840@nixpkgs.nixlore.dev>
References: <71079@nixpkgs.nixlore.dev> <71079.patch.956c60eda840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71079#discussion_r334274143
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
> @@ -0,0 +1,249 @@
> [...]
> +          assertion = cfg.font == null && cfg.iconTheme == null;
> +          message = "`qt.font` and `qt.iconTheme` are only supported by kde platform.";
> +        }
> +      ];
> +      environment.variables.QT_QPA_PLATFORMTHEME = "qgnomeplatform";
> +      # TODO: make this optional once https://github.com/NixOS/nixpkgs/issues/54150 is fixed
> +      # qgnomeplatform reads theme and other settings from dconf db
> +      environment.variables.QT_STYLE_OVERRIDE = cfg.theme.name;

@worldofpeace In the past it was limited to `adwaita`, but actually `qgnomeplatform` allows any theme to use
