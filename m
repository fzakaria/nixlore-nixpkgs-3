From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobapp-game: init at 0.9.8
Date: Mon, 28 Dec 2026 02:17:05 +0000
Message-ID: <600533.rc5069753369@nixpkgs.nixlore.dev>
In-Reply-To: <600533.patch.02b3b11ca8f4@nixpkgs.nixlore.dev>
References: <600533@nixpkgs.nixlore.dev> <600533.patch.02b3b11ca8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600533#discussion_r5069753369
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228021705.6a_0vCwSCXF0xXyOUyEWwbtMl6gwMwo-ut9VCrZ7AoQ@z>

> diff --git a/pkgs/by-name/mo/mobapp-game/package.nix b/pkgs/by-name/mo/mobapp-game/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.desktop \
> +      "$out"/share/applications/io.github.vipaol.mobapp-game.desktop
> +    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.metainfo.xml \
> +      "$out"/share/metainfo/io.github.vipaol.mobapp-game.metainfo.xml
> +    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.mime.xml \
> +      "$out"/share/mime/packages/io.github.vipaol.mobapp-game.xml
> +    install -Dm644 packaging/freedesktop/io.github.vipaol.mobapp-game.png \
> +      "$out"/share/icons/hicolor/256x256/apps/io.github.vipaol.mobapp-game.png

These should probably be in `postInstall`
