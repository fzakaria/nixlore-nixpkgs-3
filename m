From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Fri, 28 Aug 2026 00:14:04 +0000
Message-ID: <555829.rc3876833799@nixpkgs.nixlore.dev>
In-Reply-To: <555829.patch.651b66243012@nixpkgs.nixlore.dev>
References: <555829@nixpkgs.nixlore.dev> <555829.patch.651b66243012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829#discussion_r3876833799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828001404.XGJfATTmQd6Q_LXodFSNFYV7NVOMsJoYYcwE6slSEoE@z>

> diff --git a/nixos/modules/programs/wayland/caelestia-shell.nix b/nixos/modules/programs/wayland/caelestia-shell.nix
> @@ -0,0 +1,227 @@
> [...]
> +            };
> +          };
> +        };
> +      }
> +
> +      (lib.mkIf cfg.hyprland.enable {
> +        programs.hyprland.enable = lib.mkDefault true;
> +      })

```suggestion
      programs.hyprland.enable = lib.mkDefault true;
```
Someone not wanting hyprland can just set this to false
