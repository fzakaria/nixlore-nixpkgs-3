From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Sun, 01 Mar 2020 18:14:09 +0000
Message-ID: <80402.rc386128467@nixpkgs.nixlore.dev>
In-Reply-To: <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.patch.a4191571d666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r386128467
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    ln -s ${fontsConf.out} ./etc/fonts/fonts.conf
> +  '';
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +    install -m 444 -D ${appimageContents}/Ripcord.desktop $out/share/applications/ripcord.desktop
> +    install -m 444 -D ${appimageContents}/Ripcord_Icon.png \
> +      $out/share/icons/hicolor/512x512/apps/ripcord.png

changing icon name without fix it in the desktop file ?
and Exec=Ripcord stills remain unavailable since you change the binary name too.
Please look https://github.com/NixOS/nixpkgs/blob/7e3320c61d18bb2c2db8b9d003c69f140db67d8a/pkgs/applications/networking/p2p/soulseekqt/default.nix#L44-L52
