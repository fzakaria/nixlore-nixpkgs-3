From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:41:37 +0000
Message-ID: <71095.rc334300974@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334299206@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334299206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334300974
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,40 +1,67 @@
> [...]
> +, enabledFlavours ? [ "curses" "tty" "gtk2" "qt" "gnome3" "emacs" ]
>  }:
>  
> -assert qt5 != null -> qt4 == null;
> -assert qt4 != null -> qt5 == null;
> +with stdenv.lib;
> +
> +assert isList enabledFlavours && enabledFlavours != [];

done. we can simply `assert inputsSatisfied`, because `mkEnablePinentry` is only called for every `enabledFlavor(s)`.
