From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.pcmanfm-qt: fix default wallpaper
Date: Sat, 20 Jun 2020 00:13:21 +0000
Message-ID: <87623.rc443082585@nixpkgs.nixlore.dev>
In-Reply-To: <87623.patch.f805871a51c6@nixpkgs.nixlore.dev>
References: <87623@nixpkgs.nixlore.dev> <87623.patch.f805871a51c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87623#discussion_r443082585
X-GitHub-Login: romildo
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

It is missing a `\` just before `)$`.

But it may be better to change `config/pcmanfm-qt/lxqt/settings.conf.in` in the source tree in the `postPatch` phase. Replace  `@LXQT_SHARE_DIR@` by `/run/current-system/sw/share/lxqt`.
