From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktouch: init at 18.12.0
Date: Sat, 12 Jan 2019 23:58:38 +0000
Message-ID: <53859.rc247329777@nixpkgs.nixlore.dev>
In-Reply-To: <53859.rc247329256@nixpkgs.nixlore.dev>
References: <53859@nixpkgs.nixlore.dev> <53859.rc247329256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53859#discussion_r247329777
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/ktouch.nix b/pkgs/applications/kde/ktouch.nix
> @@ -18,9 +18,10 @@
> [...]
>        kitemviews kcmutils kio knewstuff ktexteditor kwidgetsaddons
> -      kwindowsystem kxmlgui qtscript qtdeclarative kqtquickcharts
> +      kwindowsystem kxmlgui qtscript qtdeclarative kqtquickcharts qtx11extras 
> +      xorg.libxkbfile
>      ]
> -    ++ lib.optionals withX11 (with xorg; [ libxcb libxkbfile qtx11extras ]);
> -  #propagatedUserEnvPkgs = [ kipi-plugins libkipi (lib.getBin kinit) ];
> -  enableParallelBuilding = true;

Oops, no. Fix incoming (waiting for dependencies to build)
