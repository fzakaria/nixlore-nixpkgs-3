From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonefl: 1.20.0 -> 1.21.0
Date: Wed, 29 Aug 2018 00:42:52 +0000
Message-ID: <45668.rc213515088@nixpkgs.nixlore.dev>
In-Reply-To: <45668.rc213495290@nixpkgs.nixlore.dev>
References: <45668@nixpkgs.nixlore.dev> <45668.rc213495290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45668#discussion_r213515088
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-efl/default.nix b/pkgs/development/python-modules/python-efl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = [ python.pkgs.dbus-python ];
> +
> +  preConfigure = ''
> +    export NIX_CFLAGS_COMPILE="$(pkg-config --cflags efl) -I${python.pkgs.dbus-python}/include/dbus-1.0 $NIX_CFLAGS_COMPILE"
> +  '';
> +  
> +  preBuild = "${python}/bin/${python.executable} setup.py build_ext";

Done.
