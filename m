From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:29:25 +0000
Message-ID: <66415.rc684012499@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684012499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-client.nix b/pkgs/games/crossfire/crossfire-client.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [gtk2 pcre zlib libpng fribidi harfbuzzFull xorg.libpthreadstubs
> +    xorg.libXdmcp curl SDL SDL_image SDL_mixer util-linux libselinux libsepol];
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with lib; {
> +    description = "GTKv2 client for the Crossfire free MMORPG";
> +    homepage = "http://crossfire.real-time.com/";
> +    license = licenses.gpl2;

Do you know if the license is gpl2Only or gpl2Plus?
