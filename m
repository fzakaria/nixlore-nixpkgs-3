From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-syzygy: init at 1.0.1
Date: Fri, 13 Sep 2019 21:14:27 +0000
Message-ID: <67353.rc324370937@nixpkgs.nixlore.dev>
In-Reply-To: <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
References: <67353@nixpkgs.nixlore.dev> <67353.patch.1477e101e346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67353#discussion_r324370937
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/system-syzygy/default.nix b/pkgs/games/system-syzygy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  cargoSha256 = "03724z33dqxbbrzpvz172qh45qrgnyb801algjdcm32v8xsx81qg";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/syzygy/
> +    cp -r ${src}/data/* $out/share/syzygy/
> +    wrapProgram $out/bin/syzygy --set SYZYGY_DATA_DIR $out/share/syzygy
> +    mkdir -p $out/share/applications
> +    substitute ${desktopFile}/share/applications/system-syzygy.desktop $out/share/applications/system-syzygy.desktop \

Is there no other way to make a desktop file. Substituting feels like a bit of a hack
