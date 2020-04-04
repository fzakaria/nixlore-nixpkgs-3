From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt5: support adwaita-dark theme
Date: Sat, 04 Apr 2020 19:06:11 +0000
Message-ID: <84242.rc403505104@nixpkgs.nixlore.dev>
In-Reply-To: <84242.patch.a6580c31644a@nixpkgs.nixlore.dev>
References: <84242@nixpkgs.nixlore.dev> <84242.patch.a6580c31644a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84242#discussion_r403505104
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -6,8 +6,8 @@ let
>  
>    cfg = config.qt5;
>  
> -  isQGnome = cfg.platformTheme == "gnome" && cfg.style == "adwaita";
> -  isQtStyle = cfg.platformTheme == "gtk2" && cfg.style != "adwaita";
> +  isQGnome = cfg.platformTheme == "gnome" && (cfg.style == "adwaita" || cfg.style == "adwaita-dark");
> +  isQtStyle = cfg.platformTheme == "gtk2" && cfg.style != "adwaita" && cfg.style != "adwaita-dark";

```suggestion
  isQtStyle = cfg.platformTheme == "gtk2" && !(builtins.elem cfg.style ["adwaita" "adwaita-dark"]);
```
