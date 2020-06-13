From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Sat, 13 Jun 2020 11:45:22 +0000
Message-ID: <82043.rc439732850@nixpkgs.nixlore.dev>
In-Reply-To: <82043.rc391271873@nixpkgs.nixlore.dev>
References: <82043@nixpkgs.nixlore.dev> <82043.rc391271873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043#discussion_r439732850
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -71,17 +67,16 @@ mkDerivation rec {
> [...]
>  
> -      lrelease SonicPi.pro
> -      qmake SonicPi.pro
> -
> -      make
> +      mkdir build
> +      pushd build
> +        cmake -G "Unix Makefiles" ..

Scratch my comment about `ruby` not being present in the configurePhase, it is. I misread the logs. What is required is a file `2.6/ffi_c` which appears to be compiled by `./compile-extensions.rb`. It also needs the environment variables `SONIC_PI_HOME` and `AUBIO_LIB` ..

I agree that `CMake` should be in the `configurePhase`, but hauling in all the other stuff from the `buildPhase` feels wrong. What do you think?
