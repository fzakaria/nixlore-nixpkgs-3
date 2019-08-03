From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: add support for Pluto, soundcards, and optionally USRP
Date: Sat, 03 Aug 2019 21:03:31 +0000
Message-ID: <65671.rc310362890@nixpkgs.nixlore.dev>
In-Reply-To: <65671.rc310098752@nixpkgs.nixlore.dev>
References: <65671@nixpkgs.nixlore.dev> <65671.rc310098752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65671#discussion_r310362890
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiio/default.nix b/pkgs/development/libraries/libiio/default.nix
> @@ -17,7 +18,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    nativeBuildInputs = [ cmake flex bison ];
> -  buildInputs = [ libxml2 ];
> +  buildInputs = [ libxml2 libusb1 ];
> +
> +  postPatch = ''
> +    substituteInPlace libiio.rules.cmakein \
> +      --replace /bin/sh ${runtimeShell}

It is when you add libiio to NixOS' `services.udev.packages`. Otherwise you get the error:
```
Consider fixing the following udev rules:
/nix/store/xi7ik7ghd0sl5963d3dzqwmhkbnm7bhg-udev-rules/90-libiio.rules (originally from /nix/store/95a2gcs6ppf14jc5h4cymch13djrvmsd-libiio-0.18/etc/udev/rules.d/90-libiio.rules) contains references to /bin/sh.
```
which is actually an error ; and /bin/sh is impure anyway.
