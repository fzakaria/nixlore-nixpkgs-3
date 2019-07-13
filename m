From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 15:24:44 +0000
Message-ID: <64705.rc303209016@nixpkgs.nixlore.dev>
In-Reply-To: <64705.patch.5d053d83339d@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.patch.5d053d83339d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303209016
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "--set-default WINESERVER ${wineWowPackages.minimal}/bin/wineserver"
> +    "--prefix PATH : ${lib.makeBinPath [ winetricks gnome3.zenity ]}"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple wrapper for running Winetricks commands for Proton-enabled games";
> +    homepage = https://github.com/Matoking/protontricks;
> +    repositories.git = https://github.com/Matoking/protontricks.git;

please don't add this attribute, see https://github.com/NixOS/nixpkgs/issues/61435
