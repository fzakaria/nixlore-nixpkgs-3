From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-syzygy: init at 1.0.1
Date: Sun, 15 Sep 2019 15:43:07 +0000
Message-ID: <67353.rc324469127@nixpkgs.nixlore.dev>
In-Reply-To: <67353.rc324370937@nixpkgs.nixlore.dev>
References: <67353@nixpkgs.nixlore.dev> <67353.rc324370937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67353#discussion_r324469127
X-GitHub-Login: marius851000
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

I don't think it is possible to do this in another way to do this without breaking purity...
