From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 15:43:16 +0000
Message-ID: <64705.rc303209592@nixpkgs.nixlore.dev>
In-Reply-To: <64705.rc303209016@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.rc303209016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303209592
X-GitHub-Login: aanderse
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

Please don't let me stand in the way of you reviewing this as well @worldofpeace :smile:
