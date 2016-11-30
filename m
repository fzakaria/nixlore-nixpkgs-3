From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 07:04:51 +0000
Message-ID: <20807.rc90178556@nixpkgs.nixlore.dev>
In-Reply-To: <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev> <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#discussion_r90178556
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -75,6 +105,49 @@ stdenv.mkDerivation rec {
>          --replace '<BINARY_LOCATION>' "$out/bin/arduino" \
>          --replace '<ICON_NAME>' "$out/share/arduino/icons/128x128/apps/arduino.png"
>      ''}
> +
> +
> +    ${stdenv.lib.optionalString (withTeensyduino == true) "

This would look much nicer if it were a separate `'''...'''` block after the initial `installPhase` text block instead of inline.
