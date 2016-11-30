From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 07:04:00 +0000
Message-ID: <20807.rc90178481@nixpkgs.nixlore.dev>
In-Reply-To: <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev> <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#discussion_r90178481
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -26,7 +49,13 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ jdk ant libusb libusb1 unzip zlib ncurses5 readline ];
> +  teensyduino_src = fetchurl {
> +    url = "http://www.pjrc.com/teensy/td_131/TeensyduinoInstall.linux64";
> +    sha256 = "1q4wv6s0900hyv9z1mjq33fr2isscps4q3bsy0h12wi3l7ir94g9";
> +  };
> +
> +  buildInputs = [ jdk ant libusb libusb1 unzip zlib ncurses5 readline
> +  ] ++ stdenv.lib.optionals (withTeensyduino == true) [ upx xvfb_run xdotool ];

No need to compare `== true`
