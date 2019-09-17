From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Touchups for nixos/xfce4-14 for 19.09
Date: Tue, 17 Sep 2019 23:45:49 +0000
Message-ID: <68983.rc325430814@nixpkgs.nixlore.dev>
In-Reply-To: <68983.patch.0b73294d60c1@nixpkgs.nixlore.dev>
References: <68983@nixpkgs.nixlore.dev> <68983.patch.0b73294d60c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68983#discussion_r325430814
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
> @@ -69,16 +70,18 @@ in
> [...]
>        garcon
> -      gtk-xfce-engine
>        libxfce4ui
>        xfconf
>  
>        mousepad
> +      parole
> +      pavucontrol

Should this be included only if `config.hardware.pulseaudio.enable`?
