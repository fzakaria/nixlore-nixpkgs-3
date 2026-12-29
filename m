From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobapp-game: init at 0.9.8
Date: Tue, 29 Dec 2026 22:58:12 +0000
Message-ID: <600533.rc5092102032@nixpkgs.nixlore.dev>
In-Reply-To: <600533.rc5069753369@nixpkgs.nixlore.dev>
References: <600533@nixpkgs.nixlore.dev> <600533.rc5069753369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600533#discussion_r5092102032
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I don't think so. Almost all Gradle packages in nixpkgs use a custom installPhase. Even the nixpkgs manual for Gradle uses a custom installPhase. Gradle usually does not have an install commnad, which is why most packages use their own installPhase.
