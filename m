From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: 26.04 -> 26.12
Date: Tue, 29 Dec 2026 14:29:22 +0000
Message-ID: <608936.rc5086976071@nixpkgs.nixlore.dev>
In-Reply-To: <608936.patch.8809e7abd392@nixpkgs.nixlore.dev>
References: <608936@nixpkgs.nixlore.dev> <608936.patch.8809e7abd392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608936#discussion_r5086976071
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229142922.dJIaKtCmWKVsGJuasFhMQ0Hdxc_Q-vv0-LWqOceD12E@z>

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -77,11 +79,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
>    postInstall = ''
>      install -Dm0644 README.md resources/default-config.kdl -t $doc/share/doc/niri
>      mv docs/wiki $doc/share/doc/niri/wiki
>  
>      install -Dm0644 resources/niri.desktop -t $out/share/wayland-sessions
> +    install -Dm644 resources/niri.png -t $out/share/icons/hicolor/256x256/apps
> +    install -Dm644 resources/niri.svg -t $out/share/icons/hicolor/scalable/apps

The others add the leading 0 here, maybe nice to keep things consistent.
