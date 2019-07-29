From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: 18.1 -> 18.3
Date: Mon, 29 Jul 2019 06:54:09 +0000
Message-ID: <64383.rc308077362@nixpkgs.nixlore.dev>
In-Reply-To: <64383.patch.e712667ffd38@nixpkgs.nixlore.dev>
References: <64383@nixpkgs.nixlore.dev> <64383.patch.e712667ffd38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64383#discussion_r308077362
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -42,21 +42,36 @@ assert usbSupport   -> libusb != null && ! udevSupport; # libusb won't be used i
> [...]
>      repo   = "xbmc";
>      rev    = "${kodiVersion}-${rel}";
> -    sha256 = "1w26aqvzxv4c70gcd1vw1pldapsc2xcacwq9b7dqx5m44j0zx1dc";
> +    sha256 = "18fbl5hs3aqccrn0m3x7hp95wlafjav0yvrwmb5q3gj24mwf6jld";
> +  };
> +
> +  cmakeProto = fetchurl {
> +    url = "https://raw.githubusercontent.com/pramsey/libght/master/cmake/modules/CheckPrototypeExists.cmake";

Since this is on master it isn't stable.
Is it possible you could just add this file into nixpkgs?
