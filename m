From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Fri, 13 Mar 2020 15:20:41 +0000
Message-ID: <81840.rc392294590@nixpkgs.nixlore.dev>
In-Reply-To: <81840.rc392222072@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev> <81840.rc392222072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#discussion_r392294590
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  postInstall = ''
> +    install -d $out/share/{man/man1,applications,BambooTracker,icons/hicolor/{16x16,256x256}/apps}
> +    install -t $out/share/man/man1/      ../BambooTracker*.1
> +    install -t $out/share/applications/  ../BambooTracker.desktop
> +    cp -at     $out/share/BambooTracker/ ../demos
> +
> +    for size in 16x16 256x256; do
> +      install res/icon/icon_$size.png $out/share/icons/hicolor/$size/apps/BambooTracker.png

Gonna change it to `install -Dm644` for the icons & desktop file.

I saw `installManPage` being used in a recent PR, should I use that instead for the manpages?

For the demos, I don't know how to `install` a whole directory with subdirectories. Should I just `chmod 644 -R $out/share/BambooTracker/demos` after `cp`ing them over?
