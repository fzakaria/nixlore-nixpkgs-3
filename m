From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sat, 13 Jul 2019 15:41:01 +0000
Message-ID: <64705.rc303209533@nixpkgs.nixlore.dev>
In-Reply-To: <64705.rc303209016@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev> <64705.rc303209016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#discussion_r303209533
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

I'd say for @aanderse review it would be a good idea to do that.
That way we can review a new set of commits that has those fixes instead of reviewing
from scratch again.
