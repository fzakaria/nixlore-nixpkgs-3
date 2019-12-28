From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix services.xserver.extraLayouts under GNOME 3
Date: Sat, 28 Dec 2019 11:26:12 +0000
Message-ID: <76591.rc361790557@nixpkgs.nixlore.dev>
In-Reply-To: <76591.patch.636dabcf806e@nixpkgs.nixlore.dev>
References: <76591@nixpkgs.nixlore.dev> <76591.patch.636dabcf806e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76591#discussion_r361790557
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/extra-layouts.nix b/nixos/modules/services/x11/extra-layouts.nix
> @@ -158,6 +158,10 @@ in
>  
>      });
>  
> +    environment.sessionVariables = {
> +      XKB_CONFIG_ROOT = "${pkgs.xkb_patched}/etc/X11/xkb";

Maybe we could add a link to the docs here.
