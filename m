From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 16 Feb 2021 21:04:38 +0000
Message-ID: <83434.rc577137017@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc576734912@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc576734912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r577137017
X-GitHub-Login: bachp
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

Files are now taken from https://github.com/cryptomator/cryptomator-linux/tree/master/resources/appimage/AppDir/
