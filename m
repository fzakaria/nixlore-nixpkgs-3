From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mame: init at 0.215
Date: Sun, 03 Nov 2019 16:46:15 +0000
Message-ID: <72319.rc341861141@nixpkgs.nixlore.dev>
In-Reply-To: <72319.patch.d296e58f6dcf@nixpkgs.nixlore.dev>
References: <72319@nixpkgs.nixlore.dev> <72319.patch.d296e58f6dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72319#discussion_r341861141
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mame/default.nix b/pkgs/misc/emulators/mame/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +let
> +  majorVersion = "0";
> +  minorVersion = "215";
> +
> +  desktopItem = makeDesktopItem {
> +    name = "MAME";
> +    exec = "mame${if stdenv.is64bit then "64" else ""}";

How about `optionalString stdenv.is64Bit "64"`?
