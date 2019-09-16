From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-syzygy: init at 1.0.1
Date: Mon, 16 Sep 2019 07:20:05 +0000
Message-ID: <67353.rc324533927@nixpkgs.nixlore.dev>
In-Reply-To: <67353.rc324370937@nixpkgs.nixlore.dev>
References: <67353@nixpkgs.nixlore.dev> <67353.rc324370937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67353#discussion_r324533927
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

While it is true that it will expect it to be in the path I can't see a situation where the desktop item is exposed but the program is not in your path
