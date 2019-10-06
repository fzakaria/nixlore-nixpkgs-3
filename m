From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add module option to set users profile picture
Date: Sun, 06 Oct 2019 15:48:09 +0000
Message-ID: <70492.rc331796285@nixpkgs.nixlore.dev>
In-Reply-To: <70492.patch.67dde26a38a7@nixpkgs.nixlore.dev>
References: <70492@nixpkgs.nixlore.dev> <70492.patch.67dde26a38a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70492#discussion_r331796285
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -39,7 +47,7 @@ let
>      [Theme]
>      Current=${cfg.theme}
>      ThemeDir=/run/current-system/sw/share/sddm/themes
> -    FacesDir=/run/current-system/sw/share/sddm/faces
> +    FacesDir=${facesEnv}

This is a breaking change. Instead, I think we should leave `FacesDir=/run/current-system/sw/share/sddm/faces` and just add `facesEnv` to `environment.systemPackages`.
