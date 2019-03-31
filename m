From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] deepin updates
Date: Sun, 31 Mar 2019 21:42:07 +0000
Message-ID: <58634.rc270686223@nixpkgs.nixlore.dev>
In-Reply-To: <58634.patch.8532ff49e14d@nixpkgs.nixlore.dev>
References: <58634@nixpkgs.nixlore.dev> <58634.patch.8532ff49e14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58634#discussion_r270686223
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dde-daemon/default.nix b/pkgs/desktops/deepin/dde-daemon/default.nix
> @@ -78,6 +94,9 @@ buildGoPackage rec {
>    installPhase = ''
>      make install PREFIX="$out" -C go/src/${goPackagePath}
>      remove-references-to -t ${go} $out/lib/deepin-daemon/*
> +    wrapProgram $out/lib/deepin-daemon/dde-session-daemon \

Why can't you make use of `wrapGAppsHook`?
