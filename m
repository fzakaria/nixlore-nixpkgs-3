From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 07:03:38 +0000
Message-ID: <20807.rc90178447@nixpkgs.nixlore.dev>
In-Reply-To: <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev> <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#discussion_r90178447
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -14,10 +17,30 @@ let
> [...]
> +    xorg.libXinerama
> +    zlib
> +  ];
>  in
>  stdenv.mkDerivation rec {
>    version = "1.6.12";
> -  name = "arduino${stdenv.lib.optionalString (withGui == false) "-core"}-${version}";
> +  name = "${if (withTeensyduino == true) then "teensyduino" else "arduino"}${stdenv.lib.optionalString (withGui == false) "-core"}-${version}";

Could we move this two `if` into the `let` above and just insert the values here? To me it gets a bit unclear.
