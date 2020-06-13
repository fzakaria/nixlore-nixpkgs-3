From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspice: init at 1.4.3
Date: Sat, 13 Jun 2020 09:06:02 +0000
Message-ID: <88688.rc439723395@nixpkgs.nixlore.dev>
In-Reply-To: <88688.patch.dff4eac27517@nixpkgs.nixlore.dev>
References: <88688@nixpkgs.nixlore.dev> <88688.patch.dff4eac27517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88688#discussion_r439723395
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspice/default.nix b/pkgs/development/python-modules/pyspice/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    libngspice
> +  ];
> +
> +  doCheck = false;
> +  pythonImportsCheck = [ "PySpice" ];
> +
> +  postPatch = ''
> +    substituteInPlace PySpice/Spice/NgSpice/Shared.py --replace "ffi.dlopen(self.library_path)" "ffi.dlopen('${libngspice}/lib/libngspice.so')"

use `stdenv.hostPlatform.extensions.sharedLibrary` instead of `.so`
