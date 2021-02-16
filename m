From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 16 Feb 2021 11:00:13 +0000
Message-ID: <83434.rc576734912@nixpkgs.nixlore.dev>
In-Reply-To: <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.patch.3446cf39b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r576734912
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +     --prefix PATH : "$out/usr/share/cryptomator/libs/:${lib.makeBinPath [ openjdk glib ]}" \
> +     --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ fuse ]}" \
> +     --set JAVA_HOME "$openjdk"
> +
> +    # install desktop entry
> +    install -Dm644 -t $out/share/applications ${desktopItem}/share/applications/*
> +    install -Dm644 "${./org.cryptomator.Cryptomator.svg}" "$out/share/icons/hicolor/scalable/apps/org.cryptomator.Cryptomator.svg"
> +    install -Dm644 "${./org.cryptomator.Cryptomator.png}" "$out/share/icons/hicolor/512x512/apps/org.cryptomator.Cryptomator.png"

I agree that those should be fetched from a URL. They could e.g. be extracted from the AppImage like the AUR package does (https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=cryptomator) but we should even be able to get them without having to fetch the AppImage (and since the AppImage asset is hopefully built via CI/CD that should reveal where the files come from).

> In the best case they would be part of the source itself, so maybe this should be fixed in their source repo?

Seems like they already have quite a lot of PNG files in their repo (https://github.com/cryptomator/cryptomator/search?q=extension%3Apng and there's also https://github.com/cryptomator/cryptomator.github.io/tree/develop/static/img) so if the required two files aren't already there it might be a good idea to open an upstream issue (this part should at least be documented for packagers).
