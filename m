From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Wed, 30 Nov 2016 14:15:01 +0000
Message-ID: <20807.rc90239237@nixpkgs.nixlore.dev>
In-Reply-To: <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev> <20807.patch.ee21d35fd0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#discussion_r90239237
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/arduino/arduino-core/default.nix b/pkgs/development/arduino/arduino-core/default.nix
> @@ -26,7 +57,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0rz8dv1mncwx2wkafakxqdi2y0rq3f72fr57cg0z5hgdgdm89lkh";
>    };
>  
> -  buildInputs = [ jdk ant libusb libusb1 unzip zlib ncurses5 readline ];
> +  teensyduino_src = fetchurl {
> +    url = "http://www.pjrc.com/teensy/td_131/TeensyduinoInstall.${teensy_architecture}";
> +    sha256 = "1q4wv6s0900hyv9z1mjq33fr2isscps4q3bsy0h12wi3l7ir94g9";

sha256 is architecture dependent
