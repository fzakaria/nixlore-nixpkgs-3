From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:44:26 +0000
Message-ID: <71095.rc334301139@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.a4916fdea568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334301139
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,60 +1,96 @@
> [...]
>      sha256 = "0w35ypl960pczg5kp6km3dyr000m1hf0vpwwlh72jjkjza36c1v8";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> -  buildInputs =
> -    [ libgpgerror libassuan libcap libsecret gtk2 gcr ncurses qt4 ]
> -    ++ stdenv.lib.optional (qt5 != null) qt5.qtbase;
> +  nativeBuildInputs = [ pkgconfig autoreconfHook qt.wrapQtAppsHook ];

Can we add `qt.wrapQtAppsHook` only when building qt flavour? It still adds some qt deps into build closure.
