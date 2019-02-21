From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopencl: fix build
Date: Thu, 21 Feb 2019 07:23:30 +0000
Message-ID: <56082.rc258804718@nixpkgs.nixlore.dev>
In-Reply-To: <56082.rc258804106@nixpkgs.nixlore.dev>
References: <56082@nixpkgs.nixlore.dev> <56082.rc258804106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56082#discussion_r258804718
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
> @@ -11,16 +11,18 @@
> [...]
>    version = "2018.2.2";
>  
>    checkInputs = [ pytest ];
> -  buildInputs = [ opencl-headers ocl-icd ];
> +  buildInputs = [ opencl-headers ocl-icd pkgs.pybind11 ];
>  
> -  propagatedBuildInputs = [ numpy cffi pytools decorator appdirs six Mako ];
> +  propagatedBuildInputs = [ numpy cffi pytools decorator appdirs six Mako pybind11 ];

No, wait, this is non-native because it will be linked to, so `buildInputs`. @dotlambda seems we have a case here where `setup_requires` does *not* map to `nativeBuildInputs`.
