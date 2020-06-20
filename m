From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.pcmanfm-qt: fix default wallpaper
Date: Sat, 20 Jun 2020 12:21:52 +0000
Message-ID: <87623.rc443126973@nixpkgs.nixlore.dev>
In-Reply-To: <87623.rc443082585@nixpkgs.nixlore.dev>
References: <87623@nixpkgs.nixlore.dev> <87623.rc443082585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87623#discussion_r443126973
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
> @@ -42,6 +42,13 @@ mkDerivation rec {
>  
>    passthru.updateScript = lxqtUpdateScript { inherit pname version src; };
>  
> +  preFixup = ''
> +    sed -i 's|^\(Wallpaper=\)/nix/store/.*\(/lxqt-origami-light.png)$|\1/run/current-system/sw/share/lxqt/themes/frost\2|' $out/share/pcmanfm-qt/lxqt/settings.conf

Yes, that seems a better place for patching.
