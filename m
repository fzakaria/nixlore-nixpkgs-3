From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonefl: 1.20.0 -> 1.21.0
Date: Wed, 29 Aug 2018 00:40:38 +0000
Message-ID: <45668.rc213514791@nixpkgs.nixlore.dev>
In-Reply-To: <45668.rc213495334@nixpkgs.nixlore.dev>
References: <45668@nixpkgs.nixlore.dev> <45668.rc213495334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45668#discussion_r213514791
X-GitHub-Login: romildo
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

> Is this phase not the default?

I do not think so, because without it most of the files are not installed. It was already present in prior versions of the nix expression.
