From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonefl: 1.20.0 -> 1.21.0
Date: Tue, 28 Aug 2018 22:40:47 +0000
Message-ID: <45668.rc213495334@nixpkgs.nixlore.dev>
In-Reply-To: <45668.patch.4637166ead62@nixpkgs.nixlore.dev>
References: <45668@nixpkgs.nixlore.dev> <45668.patch.4637166ead62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45668#discussion_r213495334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  preConfigure = ''
> +    export NIX_CFLAGS_COMPILE="$(pkg-config --cflags efl) -I${python.pkgs.dbus-python}/include/dbus-1.0 $NIX_CFLAGS_COMPILE"
> +  '';
> +  
> +  preBuild = "${python}/bin/${python.executable} setup.py build_ext";
> +
> +  installPhase= "${python}/bin/${python.executable} setup.py install --prefix=$out";

Is this phase not the default?
