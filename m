From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Tue, 31 Mar 2020 14:34:06 +0000
Message-ID: <78872.rc400962994@nixpkgs.nixlore.dev>
In-Reply-To: <78872.rc399488912@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.rc399488912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r400962994
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,57 +1,143 @@
> [...]
>      "-DBUILD_XCFUN=0"
> +    "-DENABLE_XCFUN=1"
>    ];
> -  dontUseCmakeConfigure = true;
> +  # Configure CMake to build C files in pyscf/lib
> +  preConfigure = ''
> +    pushd pyscf/lib
> +  '';

I tried this, but the rest of the python build process expects files in ``PWD/pyscf/lib/build``.
