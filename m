From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nrfutil: init at 5.2.0
Date: Tue, 21 May 2019 18:53:57 +0000
Message-ID: <61831.rc286175220@nixpkgs.nixlore.dev>
In-Reply-To: <61831.patch.ef22dd015dd5@nixpkgs.nixlore.dev>
References: <61831@nixpkgs.nixlore.dev> <61831.patch.ef22dd015dd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61831#discussion_r286175220
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pc-ble-driver-py/default.nix b/pkgs/development/python-modules/pc-ble-driver-py/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    cd python
> +  '';
> +
> +  preBuild = ''
> +    pushd ../build
> +    cmake ..
> +    make -j $NIX_BUILD_CORES

This package is a bit tricky to build.  There is a `python/setup.py` file, however the `setup.py` does not build the native extension.  The native extension is instead built by a top-level cmake file that *copies* the binary into the `python` directory.  The pypi packages bundle the pre-built binaries...
